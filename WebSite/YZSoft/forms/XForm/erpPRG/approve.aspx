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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/erpPRG/MasterView.ascx" TagPrefix="uc3" TagName="MasterView" %>

<script runat="server">
    const string masterTable = "ERPPRG";
    protected void Page_Load(object sender, EventArgs e)
    {
        uceFormHeader.FormName = PageLangs.Get("eformRGP_FormName", "庶務請購單");

        uceFormApply.Visible = string.IsNullOrEmpty(this.did);

        hidCocode.XDataBind = hidCocode.GetBPMBindingString(masterTable);
        hidFormInstID.XDataBind = hidFormInstID.GetBPMBindingString(masterTable);
        hidDocType.XDataBind = hidDocType.GetBPMBindingString(masterTable);
        ddlDestinationUserE.XDataBind = ddlDestinationUserE.GetBPMBindingString(masterTable);

        MasterView.CoCode = erpCoCode;
        MasterView.DocType = erpDocType;
        MasterView.FormInstID = erpFormInstID;
        MasterView.DataBind();

        divAssignEmpNo.Visible = (GetBPstation() == "P");
        if (divAssignEmpNo.Visible)
        {
            var frmSrv = new ERPPRGService();
            ddlDestinationUserE.DataSource = frmSrv.GetOptionsForStationE(erpCoCode);
            ddlDestinationUserE.DataBind();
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
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/erp/erpPRG.js?20240603"></script>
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
                    <!-- 各表單內容 -->
                    <uc3:MasterView runat="server" ID="MasterView" />
                    <div class="row TBborder mt-4" runat="server" id="divAssignEmpNo">
                        <div class="col-2 Title bg-gray">
                            <span class="TableText font-red">*</span><%=PageLangs.Get("AssignEmpNo", "指派採購人員")%>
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

            var validateMsg01 = '<%= PageLangs.Get("RPG_Validate_Msg01","請選擇指派採購人員") %>';

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
            });

            TOPCO.FnBeforeSubmit = function (data) {
                return DoTransaction(data);
            }

            //送件提交後事件              
            TOPCO.FnAfterPost = function (data) {
                if (data['success'] === false) return;

                switch (TOPCO.getBPStation()) {
                    case 'E':
                        return FinishHandle(data.TaskID);
                    default:
                        break;
                }
            };
            //退件給申請人事件
            TOPCO.FnAfterRecedeApply = function (data) {
                if (data['success'] === false) return;

                return RecedeTXN(true);
            };
            //退件給非申請人事件
            TOPCO.FnAfterRecedeOther = function (data) {
                if (data['success'] === false) return;

                return RecedeTXN(false);
            };
        </script>
    </form>
</body>
</html>
