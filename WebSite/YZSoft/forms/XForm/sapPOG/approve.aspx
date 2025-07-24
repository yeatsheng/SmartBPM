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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/sapPOG/MasterView.ascx" TagPrefix="uc3" TagName="MasterView" %>

<script runat="server">
    const string masterTable = "SAPPOG";
    protected void Page_Load(object sender, EventArgs e)
    {
        uceFormHeader.FormName = PageLangs.Get("eformsap_sapPOG_FormName", "\u975e\u696d\u52d9\u6027\u63a1\u8cfc\u55ae");  // 非業務性採購單

        // Setup data binding
        SetupDataBinding();
        
        // Initialize MasterView control
        InitializeMasterView();

        // Assign purchasing personnel logic
        divAssignEmpNo.Visible = (GetBPstation() == "P");
        //if (divAssignEmpNo.Visible)
        //{
        //    var frmSrv = new sapPOGService();
        //    ddlDestinationUserE.DataSource = frmSrv.GetOptionsForStationE(erpCoCode);
        //    ddlDestinationUserE.DataBind();
        //}
    }

    /// <summary>
    /// Setup data binding for form controls
    /// </summary>
    private void SetupDataBinding()
    {
        // Hidden field binding
        hidCocode.XDataBind = hidCocode.GetBPMBindingString(masterTable);
        hidFormInstID.XDataBind = hidFormInstID.GetBPMBindingString(masterTable);
        hidDocType.XDataBind = hidDocType.GetBPMBindingString(masterTable);

        // Approval input field binding (審核意見輸入)
        txtApprovalInput.XDataBind = txtApprovalInput.GetBPMBindingString(masterTable, "APPROVAL_INPUT");

        // Assign purchasing personnel field binding
        ddlDestinationUserE.XDataBind = ddlDestinationUserE.GetBPMBindingString(masterTable);
    }
    
    /// <summary>
    /// Initialize MasterView control with data
    /// </summary>
    private void InitializeMasterView()
    {
        // Set MasterView properties
        ucMasterView.CoCode = erpCoCode;
        ucMasterView.FormInstID = erpFormInstID;
        ucMasterView.DocType = "sapPOG";
        
        // Bind data to MasterView
        ucMasterView.DataBind();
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
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/erp/sapPOG.js?20240603"></script>
</head>
<body>
    <form runat="server">
        <aspxform:XTextBox ID="hidCocode" runat="server" HiddenInput="true"></aspxform:XTextBox>
        <aspxform:XTextBox ID="hidFormInstID" runat="server" HiddenInput="true"></aspxform:XTextBox>
        <aspxform:XTextBox ID="hidDocType" runat="server" HiddenInput="true"></aspxform:XTextBox>
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <br />
                    
                    <!-- 使用新的 sapPOG MasterView 共用元件 -->
                    <uc3:MasterView ID="ucMasterView" runat="server" />
                    <br />
                    
                    <!-- 保留審核意見輸入區塊，因為這是審核頁面特有的功能 -->
                    <div class="row TBborder">
                        <div class="col-12 Title bg-gray LineR"><%=PageLangs.Get("ApprovalInput", "\u5be9\u6838\u610f\u898b\u8f38\u5165")%></div> <!-- 審核意見輸入 -->
                    </div>
                    <div class="row TBborder">
                        <div class="col-12 ContentB" style="min-height: 120px;">
                            <aspxform:XTextBox ID="txtApprovalInput" runat="server" TextMode="MultiLine" Rows="5" CssClass="form-control" placeholder="請輸入審核意見..."></aspxform:XTextBox>
                        </div>
                    </div>
                    <br />
                    <div class="row TBborder mt-4" runat="server" id="divAssignEmpNo">
                        <div class="col-2 Title bg-gray">
                            <span class="TableText font-red">*</span><%=PageLangs.Get("AssignEmpNo", "\u6307\u6d3e\u63a1\u8cfc\u4eba\u54e1")%> <!-- 指派採購人員 -->
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDropDownList ID="ddlDestinationUserE" runat="server" DataTextField="text" DataValueField="value"></aspxform:XDropDownList>
                        </div>
                    </div>
                    <br />
                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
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

            var validateMsg01 = '<%= PageLangs.Get("RPG_Validate_Msg01","\u8acb\u9078\u64c7\u6307\u6d3e\u63a1\u8cfc\u4eba\u54e1") %>'; // 請選擇指派採購人員

            TOPCO.FnsReady.push(function () {
                // Form loaded event
            });

            TOPCO.FnBeforeSubmit = function (data) {
                return DoTransaction(data);
            }

            // After submit event              
            TOPCO.FnAfterPost = function (data) {
                if (data['success'] === false) return;

                switch (TOPCO.getBPStation()) {
                    case 'E':
                        return FinishHandle(data.TaskID);
                    default:
                        break;
                }
            };
            // Return to applicant event
            TOPCO.FnAfterRecedeApply = function (data) {
                if (data['success'] === false) return;

                return RecedeTXN(true);
            };
            // Return to non-applicant event
            TOPCO.FnAfterRecedeOther = function (data) {
                if (data['success'] === false) return;

                return RecedeTXN(false);
            };
        </script>
    </form>
</body>
</html>
