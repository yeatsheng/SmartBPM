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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UCApproveType.ascx" TagName="ucApproveType" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM165";
        var d1Table = "FRM165_D1";
        var srv = new FRM165Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform165_FormName", "專利新案申請單");

        lblTopic.XDataBind = lblTopic.GetBPMBindingString(masterTable);
        uctContext.XDataBind = uctContext.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        lblPT_NationName.XDataBind = lblPT_NationName.GetBPMBindingString(d1Table);
        lblPT_Name.XDataBind = lblPT_Name.GetBPMBindingString(d1Table);
        lblPT_Inventor.XDataBind = lblPT_Inventor.GetBPMBindingString(d1Table);
        lblPT_Owner.XDataBind = lblPT_Owner.GetBPMBindingString(d1Table);
        hidPT_ManualName.XDataBind = hidPT_ManualName.GetBPMBindingString(d1Table);
        attFileID.XDataBind = attFileID.GetBPMBindingString(tableName: "FRM165_D1", colName: "PT_ManualFileID");
        attFileID.Enabled = false;
        if (GetBPstation().Equals("B") || GetBPstation().Equals("C"))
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
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform165.js?20231226"></script>
    <style>
        .RowStyle {
            margin-top: 100px;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform165_Topic", "主旨")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblTopic" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform165_Context", "說明")%></span>
                        </div>
                        <div class="col-10 ContentB">
                                <uc3:ucHtmlText ID="uctContext" runat="server" />
                        </div>
                    </div>
                    <br />
                    <table class="table table-bordered" id="tableD1" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="TBborder d-none" style="width: 100px;" id="thGno" runat="server"></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="TBborder bg-yellow d-none" style="width: 100px;">
                                    <div class="Title RowStyle">
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                    </div>
                                </td>
                                <td class="pt-0 pl-0 pb-0 pr-0" style="border-top:1px solid rgb(182, 182, 182);">
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <%=PageLangs.Get("eform165_Nation", "國別")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XLabel ID="lblPT_NationName" runat="server"></aspxform:XLabel>
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <%=PageLangs.Get("eform165_Name", "專利名稱")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XLabel ID="lblPT_Name" runat="server"></aspxform:XLabel>
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <%=PageLangs.Get("eform165_Inventor", "發明人")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XLabel ID="lblPT_Inventor" runat="server"></aspxform:XLabel>
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <%=PageLangs.Get("eform165_Owner", "所有權人")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XLabel ID="lblPT_Owner" runat="server"></aspxform:XLabel>
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <%=PageLangs.Get("eform165_ManualName", "專利說明書")%>
                                        </div>
                                        <div class="col-10 ContentB BrText">
                                            <aspxform:XAttachments ID="attFileID" runat="server" Width="100%" ></aspxform:XAttachments>
                                             <aspxform:XTextBox ID="hidPT_ManualName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" IsShowUploader="true" ></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true" ></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidIsShowApproveType" runat="server" />
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                return approveDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                return approveDoTransaction(data);
            }

            TOPCO.FnsReady.push(function () {
                var frm165 = agent.FormTablesByName.FRM165.Rows[0];
                var rows = agent.FormTablesByName['FRM165_D1'].Rows;
                var count = rows.length;

                //多筆時顯示編號
                if (count > 1) {
                    for (var i = 0; i < count; i++) {
                        $("div[id=gnoD1]").eq(i).parent().parent().removeClass('d-none');
                    }
                }
            });

            TOPCO.FnAttachmentsReady = function () {
                var bpStation = $("#hidBpStation").val();
                TOPCO.showAllAttachDel(false);
            }

            validateMsg = {
                txtTopicValue: '<%= PageLangs.Get("eform165_validate_txtTopicValue","主旨為必填！") %>',
                txtContextVaule: '<%= PageLangs.Get("eform165_validate_txtContextVaule","說明為必填！") %>',
                ddlPT_NationIDValue: '<%= PageLangs.Get("eform165_validate_ddlPT_NationIDValue","請選擇要申請的國別資料！") %>',
                txtPT_NameValue: '<%= PageLangs.Get("eform165_validate_txtPT_NameValue","專利為必填！") %>',
                txtPT_InventorValue: '<%= PageLangs.Get("eform165_validate_txtPT_InventorValue","發明人為必填！") %>',
                txtPT_OwnerValue: '<%= PageLangs.Get("eform165_validate_txtPT_OwnerValue","所有權人為必填！") %>',
                txtPT_ManualNameValue: '<%= PageLangs.Get("eform165_validate_txtPT_ManualNameValue","專利說明書為必填！") %>',
                notOnlyValid: '<%= PageLangs.Get("eform165_validate_notOnlyValid","國別不能重複！") %>',
            };
        </script>
    </form>
</body>
</html>
