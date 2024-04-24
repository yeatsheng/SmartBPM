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
        var masterTable = "FRM163";
        var d1Table = "FRM163_D1";
        var srv = new FRM163Service(_dbSrv);
        var BPstation=GetBPstation();
        hidBpStation.Value =BPstation;
        uceFormHeader.FormName = PageLangs.Get("eform163_FormName", "商標新案申請單");
        lblTopicTitle.InnerText = PageLangs.Get("eform163_Purpose", "主旨");
        lblContextTitle.InnerText = PageLangs.Get("eform163_illustrate", "說明");
        uctTopic.XDataBind = uctTopic.GetBPMBindingString(masterTable);
        uctContext.XDataBind = uctContext.GetBPMBindingString(masterTable);
        hidIPR_ID.XDataBind = hidIPR_ID.GetBPMBindingString(masterTable);
        hidLegalIPR.XDataBind = hidLegalIPR.GetBPMBindingString(masterTable);
        tableD1.SetGridAttr(d1Table);
        lblTM_NationName.XDataBind = lblTM_NationName.GetBPMBindingString(d1Table);
        uctTM_Name.XDataBind = uctTM_Name.GetBPMBindingString(d1Table);
        uctTM_Color.XDataBind = uctTM_Color.GetBPMBindingString(d1Table);
        uctTM_Products.XDataBind = uctTM_Products.GetBPMBindingString(d1Table);
        hidTM_LogoName.XDataBind = hidTM_LogoName.GetBPMBindingString(d1Table);
        attFileID.XDataBind = attFileID.GetBPMBindingString(tableName: "FRM163_D1", colName: "TM_LogoFileID");
        attFileID.Enabled = false;

        if (BPstation.Equals("B") || BPstation.Equals("C"))
        {
            uceFormFileUpload.ReadOnly = false;
        }
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }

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
    <script src="../../scripts/eForm/eform163.js?20240424"></script>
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
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">                          
                            <label id="lblTopicTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentB">                         
                             <uc3:ucHtmlText ID="uctTopic" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblContextTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctContext" runat="server" />
                        </div>
                    </div>

                    <div class="mt-4">
                        <table id="tableD1" runat="server" class="table table-bordered">
                            <thead>
                                <tr class="text-center table-secondary">
                                    <td id="D1ItemIdTitle" class="TBborder align-middle" style="display: none; width: 10%"></td>
                                    <td class="TBborder align-middle" style="display: none;"></td>

                                    <td id="DelD1ItemTitle" class="TBborder align-middle" style="display: none; width: 10%"></td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr id="rowD1" class="bg-white text-center">
                                    <td name="D1ItemId" class="Tb-middle TBborder bg-yellow" style="display: none; width: 10%">
                                        <div>
                                            <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                        </div>
                                    </td>

                                    <td class="TBborder" style="padding: 0px">
                                        <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                              
                                                <label name="lblTM_NationTitle" runat="server" />

                                            </div>
                                            <div class="col-10 ContentB">
                                                <aspxform:XLabel ID="lblTM_NationName" runat="server"></aspxform:XLabel>
                                              
                                            </div>
                                        </div>
                                        <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                                
                                                <label name="lblTM_NameTitle" runat="server" />

                                            </div>
                                            <div class="col-10 ContentB">
                                               
                                                <uc3:ucHtmlText ID="uctTM_Name" runat="server" />
                                                
                                            </div>
                                        </div>
                                        <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                                
                                                <label name="lblTM_ColorTitle" runat="server" />

                                            </div>
                                            <div class="col-10 ContentB">
                                                
                                                 <uc3:ucHtmlText ID="uctTM_Color" runat="server" />
                                            </div>
                                        </div>
                                        <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                               
                                                <label name="lblTM_LogoTitle" runat="server" />

                                            </div>
                                            <div class="col-10 ContentB">

                                                <aspxform:XAttachments ID="attFileID" runat="server" Width="100%"></aspxform:XAttachments>
                                                <aspxform:XTextBox ID="hidTM_LogoName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                                
                                                <label name="lblTM_ProductsTitle" runat="server" />

                                            </div>
                                            <div class="col-10 ContentB">
                                                <uc3:ucHtmlText ID="uctTM_Products" runat="server" />
                                               
                                            </div>
                                        </div>
                                    </td>                                  
                                </tr>
                            </tbody>                         
                        </table>
                    </div>
                     <aspxform:XTextBox ID="hidLegalIPR" runat="server" HiddenInput="true"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidIPR_ID" runat="server" HiddenInput="true"></aspxform:XTextBox>

                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" IsShowUploader="true" IsShowUploadTime="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>
                    <input type="hidden" id="hidBpStation" runat="server"/>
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
		};

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return approveDoTransaction(data);
		};
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApproveShowUI();
        });
		TOPCO.FnAfterPost = function (data) {
			//送件提交後事件
        };
		TOPCO.FnAfterRecedeApply = function (data) {
			//退件給申請人事件  
		};	
		TOPCO.FnAfterRecedeOther = function (data) {
			//退件給非申請人事件
            };
            TOPCO.FnAttachmentsReady = function () {
                var bpStation = $("#hidBpStation").val();

                if (bpStation == 'C' || bpStation == 'B') {
                    TOPCO.showAllAttachDel(false);
                }
            };

            validateMsg = {
                NationValue: '<%= PageLangs.Get("eform163_Country","國別") %>',
                NameValue: '<%= PageLangs.Get("eform163_TradeName","商標名稱") %>',
                ColorValue: '<%= PageLangs.Get("eform163_TrademarkColor","商標顏色") %>',
                LogoValue: '<%= PageLangs.Get("eform163_TrademarkGraphics","商標圖形") %>',
                ProductsValue: '<%= PageLangs.Get("eform163_Product","使用產品") %>',

          };
        </script>
    </form>
</body>
</html>
