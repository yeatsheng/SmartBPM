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
        var masterTable = "FRM007";
        var d1Table = "FRM007_D1";
        var srv = new FRM007Service(_dbSrv);

        uceFormHeader.FormName = PageLangs.Get("eform007_FormName", "文具用品請購單");
        lblDescNameTitle.Text = PageLangs.Get("eform007_Product", "品名/規格");
        lblTypeTitle.Text = PageLangs.Get("eform007_Model", "型號");
        lblUnitTitle.Text = PageLangs.Get("eform049_Unit", "單位");
        lblQtyTitle.Text = PageLangs.Get("eform007_Quantity", "數量");
        lblAmountTitle.Text = PageLangs.Get("eform007_Univalent", "單價");
        lblUseDateTitle.Text=PageLangs.Get("eform007_UseDate", "需求日期");
        lblMoneyTitle.Text = PageLangs.Get("EForm028_list04", "金額");
        lblTotalTitle.Text = PageLangs.Get("eform007_Total", "合計");
        lblSignFor.Text = PageLangs.Get("eform007_SignFor", "領用人簽收");

        tableD1.SetGridAttr(d1Table);
        lblDescName.XDataBind = lblDescName.GetBPMBindingString(d1Table);
        lblType.XDataBind = lblType.GetBPMBindingString(d1Table);
        lblUnit.XDataBind = lblUnit.GetBPMBindingString(d1Table);
        hidQty.XDataBind = hidQty.GetBPMBindingString(d1Table);
        hidAmount.XDataBind = hidAmount.GetBPMBindingString(d1Table);

        hidUseDate.XDataBind = hidUseDate.GetBPMBindingString(masterTable);
        lblUseDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidUseDate.XDataBind);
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
    <script src="../../scripts/eForm/Numeral.js"></script>
     <script src="../../scripts/eForm/eform007.js?20230830"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                   
                    <div class="mt-4 table-responsive">
                        <table id="tableD1" runat="server" class="table table-bordered tb-min-w">
                            <thead class="table-secondary">
                                <tr class="text-center">
                                    <th class="pt-0 pl-0 pb-0 pr-0">
                                        <div class="row TBborder bg-gray">
                                            <div class="col-1">
                                            </div>
                                            <div class="col-3">
                                                <aspxform:XLabel ID="lblDescNameTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-1">
                                                <aspxform:XLabel ID="lblTypeTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-1">
                                                <aspxform:XLabel ID="lblUnitTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-1">
                                                <aspxform:XLabel ID="lblQtyTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-2">
                                                <aspxform:XLabel ID="lblAmountTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-3">
                                                <aspxform:XLabel ID="lblMoneyTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                    </th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="pt-0 pl-0 pb-0 pr-0">
                                        <div class="row TBborder">
                                            <div class="col-1 align-middle bg-yellow TBLastborder">
                                                <aspxform:XGridLineNo ID="lblno" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                            </div>
                                            <div class="col-3 TBLastborder d-flex align-items-center">
                                                <uc3:ucHtmlText ID="lblDescName" runat="server" />
                                            </div>
<<<<<<< HEAD
                                            <div class="col-1 TBLastborder ">
                                                <uc3:ucHtmlText ID="lblType" runat="server"/>
=======
                                            <div class="col-1 TBLastborder d-flex align-items-center">
                                                <uc3:ucHtmlText ID="lblType" runat="server" />
>>>>>>> a95f689e7686bb6ba80c1e2feb29cdc59cc544f5
                                            </div>
                                            <div class="col-1 TBLastborder d-flex align-items-center">
                                                <uc3:ucHtmlText ID="lblUnit" runat="server" />
                                            </div>
                                            <div class="col-1 TBLastborder">
                                                <aspxform:XTextBox ID="hidQty" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XLabel ID="lblQty" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-2 TBLastborder">
                                                <aspxform:XTextBox ID="hidAmount" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XLabel ID="lblAmount" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-3 TBLastborder">
                                                <aspxform:XLabel ID="lblMoney" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                                <tr>
                                    <td class="pt-0 pl-0 pb-0 pr-0">
                                        <div class="row TBborder">
                                            <div class="col-2 bg-gray">
                                                <aspxform:XLabel ID="lblUseDateTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-5">
                                                <aspxform:XLabel ID="lblUseDate" runat="server"></aspxform:XLabel>
                                                <aspxform:XTextBox ID="hidUseDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                            <div class="col-2 bg-gray">
                                                <aspxform:XLabel ID="lblTotalTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-3">
                                                <aspxform:XLabel ID="lblTotal" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="pt-0 pl-0 pb-0 pr-0">
                                        <div class="row TBborder">
                                            <div class="col-2 bg-gray">
                                                <aspxform:XLabel ID="lblSignFor" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-10">
                                                
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                    <div class="mt-4">
                        <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                        <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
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
            showMoney();
        });
           
        </script>
    </form>
</body>
</html>
