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
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM165";
        var d1Table = "FRM165_D1";
        var srv = new FRM165Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform165_FormName", "專利新案申請單");

        txtTopic.XDataBind = txtTopic.GetBPMBindingString(masterTable);
        txtContext.XDataBind = txtContext.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        ddlPT_NationID.XDataBind = ddlPT_NationID.GetBPMBindingString(d1Table);
        hidPT_NationName.XDataBind = hidPT_NationName.GetBPMBindingString(d1Table);
        txtPT_Name.XDataBind = txtPT_Name.GetBPMBindingString(d1Table);
        hidIPR_ID.XDataBind = hidIPR_ID.GetBPMBindingString(d1Table);
        txtPT_Inventor.XDataBind = txtPT_Inventor.GetBPMBindingString(d1Table);
        txtPT_Owner.XDataBind = txtPT_Owner.GetBPMBindingString(d1Table);
        txtPT_ManualName.XDataBind = txtPT_ManualName.GetBPMBindingString(d1Table);
        
        hidPT_NationName.Express = string.Format("javascript('NationValueChange',{0})", ddlPT_NationID.XDataBind);
        hidPT_NationName.HiddenExpress = string.Format("javascript('NationValueChange',{0})", ddlPT_NationID.XDataBind);

        var nations = srv.GetNations();
        ddlPT_NationID.Items.Add(new ListItem { Value = "", Text = "" });
        foreach (var item in nations)
        {
            ddlPT_NationID.Items.Add(new ListItem { Value = item.SID, Text = item.NationName });
        }
        if (Request["tid"] != null)
        {
            hfDataTid.Value = Request["tid"].ToString();
            uceFormFileUpload.ReadOnly = true;
            ucUsereFormHistory.ReadOnly = true;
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
    <script src="../../scripts/eForm/eform165.js?20230914002"></script>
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
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="C"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span id="lblTopicTitle"><%=PageLangs.Get("eform165_Topic", "主旨")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtTopic" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span id="lblContextTitle"><%=PageLangs.Get("eform165_Context", "說明")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtContext" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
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
                                <td class="TBborder bg-yellow" style="width: 100px;">
                                    <div class="Title RowStyle">
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></div>
                                </td>
                                <td class="pt-0 pl-0 pb-0 pr-0">
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <%=PageLangs.Get("eform165_Nation", "國別")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XDropDownList ID="ddlPT_NationID" runat="server"></aspxform:XDropDownList>
                                            <aspxform:XTextBox ID="hidPT_NationName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <%=PageLangs.Get("eform165_Name", "專利名稱")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XTextBox ID="txtPT_Name" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                            <aspxform:XTextBox ID="hidIPR_ID" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <%=PageLangs.Get("eform165_Inventor", "發明人")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XTextBox ID="txtPT_Inventor" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <%=PageLangs.Get("eform165_Owner", "所有權人")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XTextBox ID="txtPT_Owner" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <%=PageLangs.Get("eform165_ManualName", "專利說明書")%>
                                        </div>
                                        <div class="col-10 ContentB BrText">
                                            <aspxform:XTextBox ID="txtPT_ManualName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                            <p class="TableText font-red" style="margin-top: 9px;"><%=PageLangs.Get("eform165_Manual_Tip", "注意:此欄位填寫專利說明書的檔名，檔名需與附加檔案一致，檔案一律在附加檔案上傳")%></p>
                                        </div>
                                    </div>
                                </td>
                                <td class="TBborder" style="width: 100px;">
                                    <div class="Title RowStyle">
                                        <button class="btn btn-danger" style="height: 38px;" type="button" onclick="delD1Row(this);"><%=PageLangs.Get("eform165_Delete", "刪除")%></button>
                                    </div>
                                </td>
                            </tr>
                        </tbody>
                        <tfoot>
                            <tr id="tfootadd" runat="server" visible="true">
                                <td colspan="3">
                                    <button class="btn btn-secondary text-start" type="button" onclick="addD1Row();"><%=PageLangs.Get("eform165_Add", "新增申請")%></button></td>
                            </tr>
                        </tfoot>
                    </table>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" HasOption="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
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
                <input type="hidden" id="hfDataTid" runat="server" />
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                return applyDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                return applyDoTransaction(data);
            }

            TOPCO.FnsReady.push(function () {
                //初始化設定
                var rows = agent.FormTablesByName['FRM165_D1'].Rows;

                //明細數量大於1個時
                if (rows.length > 1) {
                    $('#tableD1 tr:eq(1) div button').parent().parent().removeClass('d-none');
                    $('#tableD1 tr:eq(1) div button').parent().parent().parent().find('td').first().removeClass('d-none');

                    $('#thDelete').removeClass('d-none');
                    $('#tableD1 tr:eq(2) div button').parent().parent().removeClass('d-none');
                    $('#tableD1 tr:eq(2) div button').parent().parent().parent().find('td').first().removeClass('d-none');
                }
                else {
                    $('#tableD1 tr:eq(1) div button').parent().parent().addClass('d-none');
                    $('#tableD1 tr:eq(1) div button').parent().parent().parent().find('td').first().addClass('d-none');

                    $('#thDelete').addClass('d-none');
                    $('#tableD1 tr:eq(2) div button').parent().parent().addClass('d-none');
                    $('#thGno').addClass('d-none');
                    $('#tableD1 tr:eq(2) div button').parent().parent().parent().find('td').first().addClass('d-none');
                }
                TOPCO.lockRejectForm();
            });

            validateMsg = {
                txtTopicValue: '<%= PageLangs.Get("eform165_validate_txtTopicValue","主旨為必填！") %>',
                txtContextVaule: '<%= PageLangs.Get("eform165_validate_txtContextVaule","說明為必填！") %>',
                ddlPT_NationIDValue: '<%= PageLangs.Get("eform165_validate_ddlPT_NationIDValue","請選擇要申請的國別資料！") %>',
                txtPT_NameValue: '<%= PageLangs.Get("eform165_validate_txtPT_NameValue","專利名稱為必填！") %>',
                txtPT_InventorValue: '<%= PageLangs.Get("eform165_validate_txtPT_InventorValue","發明人為必填！") %>',
                txtPT_OwnerValue: '<%= PageLangs.Get("eform165_validate_txtPT_OwnerValue","所有權人為必填！") %>',
                txtPT_ManualNameValue: '<%= PageLangs.Get("eform165_validate_txtPT_ManualNameValue","專利說明書為必填！") %>',
                nationUniqueValid: '<%= PageLangs.Get("eform165_validate_nationUniqueValid","國別不能重複！") %>',
                fileUniqueValid: '<%= PageLangs.Get("eform165_validate_fileUniqueValid","附件檔案名稱不可相同，請重新更名使專利名稱可單獨對應至附件檔案名稱！") %>',
                fileUploadValid: '<%= PageLangs.Get("eform165_validate_fileUploadValid","請上傳專利說明書並且檔名標示") %>',
            };
        </script>
    </form>
</body>
</html>
