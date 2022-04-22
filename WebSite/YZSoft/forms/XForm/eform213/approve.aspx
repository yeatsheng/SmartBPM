<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var BindDB = "BPMFORMDBConnString";
        var BindTable = "FRM213";
        var srv = new FRM213Service(_dbSrv);

        uceFormHeader.FormName = PageLangs.Get("eform213_FormName", "DBA 密碼變更申請單");
        ddlTargetDB.XDataBind = ddlTargetDB.GetBPMBindingString(BindDB, BindTable);
        txtDBUserID.XDataBind = txtDBUserID.GetBPMBindingString(BindDB, BindTable);
        dtpValidityDateS.XDataBind = dtpValidityDateS.GetBPMBindingString(BindDB, BindTable);
        dtpValidityDateE.XDataBind = dtpValidityDateE.GetBPMBindingString(BindDB, BindTable);
        lblComment.XDataBind = lblComment.GetBPMBindingString(BindDB, BindTable);

        ddlTargetDB.DataSource = srv.GetTargetDB();
        ddlTargetDB.DataBind();
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title>DBA 密碼變更申請單</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <link rel="stylesheet" href="https://wenlingchen.neocities.org/BPM/scss/style.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.3.1/css/all.css" integrity="sha384-mzrmE5qonljUremFsqc01SB46JvROS7bZs3IO2EmfFsd15uHvIt+Y8vEf7N7fWAU" crossorigin="anonymous">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="" ReadOnly="true"></uc3:uceFormApplyInfoHR>

                    <h2></h2>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform213_TargetDB", "變更DB")%>
                        </div>
                        <div class="col-4">
                            <aspxform:XDropDownList ID="ddlTargetDB" DataTextField="txt" DataValueField="val" runat="server" Width="250"></aspxform:XDropDownList>
                        </div>
                        <div class="col-2B">
                            <%=PageLangs.Get("eform213_DBUserID", "DBA帳號")%>
                        </div>
                        <div class="col-4">
                            <aspxform:XTextBox ID="txtDBUserID" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" MaxLength="20"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform213_ValidityDate", "密碼有效期限")%>
                        </div>
                        <div class="col-10">
                            <aspxform:XDateTimePicker ID="dtpValidityDateS" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <div class="symbol">&nbsp;~&nbsp;</div>
                            <aspxform:XDateTimePicker ID="dtpValidityDateE" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <button class="btn btn-secondary" id="btnPWD" type="button" onclick="getPWD();" style="display: none;"><%=PageLangs.Get("eform213_GetPWD", "取得密碼")%></button>
                            <aspxform:XTextBox ID="txtTempPWD" runat="server" ForeColor="White"></aspxform:XTextBox>
                        </div>                        
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform213_Comment", "變更原因")%>
                        </div>
                        <div class="col-10">
                            <aspxform:XLabel ID="lblComment" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <h2></h2>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true" />
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" />
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory1" runat="server" ReadOnly="true" />
                    <uc3:uceFormComment ID="uceFormComment" runat="server" />

                    <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                    <uc3:uceFormApply ID="uceFormApply" runat="server" />
                </div>
            </section>
            <footer>
                footer
            </footer>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
    <script type="text/javascript">
        FnsReady.push(function () {
            agent.FormTablesByName["FRM213"].Rows[0].IsApproved == true && YZSoft.LoginUser.Account == agent.FormTablesByName["APP_EFORM_COMMON"].Rows[0].SUser ? $('#btnPWD').show() : $('#btnPWD').remove();
        });

        function getPWD() {
            var taskId = agent.FormTablesByName['APP_EFORM_COMMON'].Rows[0].TaskID;
            showLoading();
            $.ajax({
                type: 'Get',
                url: '../../Handlers/eForm213.ashx?method=GetPWD&taskId=' + taskId,
                success: function (result) {
                    var data = JSON.parse(result);
                    if (data.success != true) {
                        showLoading(false);
                        alert(data.msg);
                        return;
                    }

                    var $txtTempPWD = $('#txtTempPWD input');
                    $txtTempPWD.val(data.pwd);
                    $txtTempPWD.select();
                    document.execCommand('copy');
                    $txtTempPWD.val('');
                    showLoading(false);
                    alert('<%=PageLangs.Get("eform213_CopyPWD", "密碼已經複製到剪貼簿")%>');
                },
                error: function (jqXHR, textStatus, errorThrown) {
                    showLoading(false);
                    alert(queryFormError);
                }
            });
        }
    </script>
</body>
</html>
