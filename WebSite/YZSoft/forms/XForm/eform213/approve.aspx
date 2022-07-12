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
        chkTargetDB.XDataBind = chkTargetDB.GetBPMBindingString(BindDB, BindTable);
        txtDBUserID.XDataBind = txtDBUserID.GetBPMBindingString(BindDB, BindTable);
        dtpValidityDateS.XDataBind = dtpValidityDateS.GetBPMBindingString(BindDB, BindTable);
        dtpValidityDateE.XDataBind = dtpValidityDateE.GetBPMBindingString(BindDB, BindTable);
        lblComment.XDataBind = lblComment.GetBPMBindingString(BindDB, BindTable);

        chkTargetDB.DataSource = srv.GetTargetDB();
        chkTargetDB.DataBind();

        ucSelectCoSign.TitleName = PageLangs.Get("eform213_CoSign", "知會人員");
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title>DBA 密碼變更申請單</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220524001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220503001"></script>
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
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform213_TargetDB", "變更DB")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XCheckBoxList ID="chkTargetDB" runat="server" DataTextField="txt" DataValueField="val"></aspxform:XCheckBoxList>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform213_DBUserID", "DBA帳號")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtDBUserID" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" MaxLength="20"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform213_ValidityDate", "密碼有效期限")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDateTimePicker ID="dtpValidityDateS" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <div class="symbol">&nbsp;~&nbsp;</div>
                            <aspxform:XDateTimePicker ID="dtpValidityDateE" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <button class="btn btn-secondary" id="btnPWD" type="button" onclick="getPWD();" style="display: none;"><%=PageLangs.Get("eform213_GetPWD", "取得密碼")%></button>
                            <input type="text" value="" id="txtTmpPWD" style="color:white;border:0px;z-index:-1;">
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform213_Comment", "變更原因")%>
                        </div>
                        <div class="col-10 ContentB">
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
        TOPCO.FnsReady.push(function () {
            agent.FormTablesByName["FRM213"].Rows[0].IsApproved == true && YZSoft.LoginUser.Account == agent.FormTablesByName["APP_EFORM_COMMON"].Rows[0].SUser ? $('#btnPWD').show() : $('#btnPWD').remove();
        });

        function getPWD() {
            var taskId = agent.FormTablesByName['APP_EFORM_COMMON'].Rows[0].TaskID;
            TOPCO.showLoading();
            $.ajax({
                type: 'Get',
                url: '../../Handlers/eForm213.ashx?method=GetPWD&taskId=' + taskId,
                success: function (result) {
                    var data = JSON.parse(result);
                    if (data.success != true) {
                        TOPCO.showLoading(false);
                        alert(data.msg);
                        return;
                    }

                    var copyText = document.getElementById("txtTmpPWD");
                    copyText.value = data.pwd;
                    copyText.select();
                    copyText.setSelectionRange(0, 99999); 
                    navigator.clipboard.writeText(copyText.value);
                    TOPCO.showLoading(false);

                    alert('<%=PageLangs.Get("eform213_CopyPWD", "密碼已經複製到剪貼簿")%>');
                },
                error: function (jqXHR, textStatus, errorThrown) {
                    TOPCO.showLoading(false);
                    alert(queryFormError);
                }
            });
        }
    </script>
</body>
</html>
