<%@ Page Language="C#" Inherits="BaseForm" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM007";
        var d1Table = "FRM007_D1";
        var srv = new FRM007Service(_dbSrv);

        uceFormHeader.FormName = PageLangs.Get("eform007_FormName", "文具用品請購單");
        lblDescName.Text = PageLangs.Get("eform007_Product", "品名/規格");
        lblType.Text = PageLangs.Get("eform007_Model", "型號");
        lblUnit.Text = PageLangs.Get("eform049_Unit", "單位");
        lblQty.Text = PageLangs.Get("eform007_Quantity", "數量");
        lblAmount.Text = PageLangs.Get("eform007_Univalent", "單價");
        lblUseDate.Text=PageLangs.Get("eform007_UseDate", "需求日期");
        btnDel.InnerText=PageLangs.Get("eform007_D1DelItem", "刪除");
        btnAdd.InnerText=PageLangs.Get("eform039_D1AddItem", "新增項目");

        tableD1.SetGridAttr(d1Table);
        txtDescName.XDataBind = txtDescName.GetBPMBindingString(d1Table);
        txtType.XDataBind = txtType.GetBPMBindingString(d1Table);
        txtUnit.XDataBind = txtUnit.GetBPMBindingString(d1Table);
        txtQty.XDataBind = txtQty.GetBPMBindingString(d1Table);
        txtAmount.XDataBind = txtAmount.GetBPMBindingString(d1Table);   
        
        dtpUseDate.XDataBind = dtpUseDate.GetBPMBindingString(masterTable);
        txtQty.HiddenExpress = string.Format("javascript('txtQtyIsNaN',{0})", txtQty.XDataBind);
        txtAmount.HiddenExpress = string.Format("javascript('txtAmountIsNaN',{0})", txtAmount.XDataBind);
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
    <script src="../../scripts/eForm/eform007.js?2022"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <br />
                    <div class="mt=4">                
                        <table id="tableD1" runat="server" class="table table-bordered">
                            <thead class="table-secondary">
                                <tr class="text-center">
                                    <td class="d-none" style="width: 100px;" id="thGno" runat="server"></td>
                                    <td class="table-secondary TBborder align-middle col-5">
                                        <aspxform:XLabel ID="lblDescName" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="table-secondary TBborder align-middle col-3">
                                        <aspxform:XLabel ID="lblType" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="table-secondary TBborder align-middle col-1">
                                        <aspxform:XLabel ID="lblUnit" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="table-secondary TBborder align-middle col-1">
                                        <aspxform:XLabel ID="lblQty" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="table-secondary TBborder align-middle col-1">
                                        <aspxform:XLabel ID="lblAmount" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="table-secondary TBborder align-middle col-1"></td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr id="rowD1" class="bg-white text-center">
                                     <td class="d-none">
                                        <div class="Title RowStyle">
                                            <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                        </div>
                                    </td>
                                    <td class="align-middle TBborder col-5">
                                        <aspxform:XTextBox ID="txtDescName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </td>
                                    <td  class="align-middle TBborder col-3">
                                        <aspxform:XTextBox ID="txtType" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </td>
                                    <td  class="align-middle TBborder col-1">
                                        <aspxform:XTextBox ID="txtUnit" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </td>
                                    <td  class="align-middle TBborder col-1">
                                        <aspxform:XTextBox ID="txtQty" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                                    </td>
                                    <td  class="align-middle TBborder col-1">
                                        <aspxform:XTextBox ID="txtAmount" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"  ></aspxform:XTextBox>
                                    </td>
                                    <td  class="align-middle TBborder col-1">

                                        <button id="btnDel" runat="server" type="button" class="btn btn-link" onclick="delD1Row(this);"></button>
                                    </td>
                                </tr>
                               

                            </tbody>
                            <tfoot>
                                <tr class="bg-white text-center">
                                    <td class="tg-0pky TBborder" colspan="6">
                                        <button id="btnAdd" runat="server" type="button" class="btn btn-secondary" onclick="addD1Row()"></button>
                                    </td>
                                </tr>
                              
                            </tfoot>
                        </table>
                        <table id="tableFRM039" class="table table-bordered ">
                             <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-3">
                                    <aspxform:XLabel ID="lblUseDate" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-9 TBborder text-left">
                                    <aspxform:XDateTimePicker ID="dtpUseDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                </td>
                            </tr>
                            </table>
                   </div>

                    <br />

                    
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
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
            var now = new Date();
           
            var Today = formatInputDate(now);

            $("#dtpUseDate input").val(Today);
            
            
            TOPCO.lockRejectForm();
        });
            validateMsg = {
                ApplyItemNullValue: '<%= PageLangs.Get("eform007_validate_ApplyItemNullValue","請至少填選一組品名/規格！") %>',
                ApplyLessZeroValue: '<%= PageLangs.Get("eform007_validate_ApplyLessZeroValue","數量和單價不能小於0！") %>',
                NoDescNameValue: '<%= PageLangs.Get("eform007_validate_NoDescNameValue","品名/規格為必填！") %>',
                NoTypeValue: '<%= PageLangs.Get("eform007_validate_NoTypeValue","型號為必填！") %>',
                NoUnitValue: '<%= PageLangs.Get("eform007_validate_NoUnitValue","單位為必填！") %>',
                NoQtyValue: '<%= PageLangs.Get("eform007_validate_NoQtyValue","數量為必填！") %>',
                NoAmountValue: '<%= PageLangs.Get("eform007_validate_NoAmountValue","單價為必填！") %>',
                NanQtyValue: '<%= PageLangs.Get("eform007_validate_NanQtyValue","數量需為數字！") %>',
                NanAmountValue: '<%= PageLangs.Get("eform007_validate_NanAmountValue","單價需為數字！") %>',
                QtyIntValue: '<%= PageLangs.Get("eform007_validate_NanQtyInt","數量需為整數！") %>',
                QtyInt9Value: '<%= PageLangs.Get("eform007_validate_QtyInt9","整數只支援9位數！") %>',
                AmountInt5Value: '<%= PageLangs.Get("eform007_validate_AmountInt5","整數只支援5位數！") %>',
        };
        </script>
    </form>
</body>
</html>
