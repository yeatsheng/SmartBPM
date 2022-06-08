<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        using (var cn = _bpmSrv.GetConnection())
        {
            var members = _bpmSrv.GetRoleMember(cn, LoginUser.CoCode, "DBA");

            if (!members.Any(x => x.UserAccount == LoginUser.UserID))
            {
                HasPermission = false;
                return;
            }
        }

        var BindDB = "BPMFORMDBConnString";
        var BindTable = "FRM213";
        var today = DateTime.Now;
        var srv = new FRM213Service(_dbSrv);

        uceFormHeader.FormName = PageLangs.Get("eform213_FormName", "DBA 密碼變更申請單");
        chkTargetDB.XDataBind = chkTargetDB.GetBPMBindingString(BindDB, BindTable);
        txtDBUserID.XDataBind = txtDBUserID.GetBPMBindingString(BindDB, BindTable);
        dtpValidityDateS.XDataBind = dtpValidityDateS.GetBPMBindingString(BindDB, BindTable);
        dtpValidityDateE.XDataBind = dtpValidityDateE.GetBPMBindingString(BindDB, BindTable);
        txtComment.XDataBind = txtComment.GetBPMBindingString(BindDB, BindTable);

        dtpValidityDateS.Text = today.ToString("yyyy-MM-dd");
        dtpValidityDateE.Text = today.AddDays(30).ToString("yyyy-MM-dd");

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
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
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
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle=""></uc3:uceFormApplyInfoHR>

                    <h2></h2>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform213_TargetDB", "變更DB")%>
                        </div>
                        <div class="col-10">
                            <aspxform:XCheckBoxList ID="chkTargetDB" runat="server" DataTextField="txt" DataValueField="val"></aspxform:XCheckBoxList>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform213_DBUserID", "DBA帳號")%>
                        </div>
                        <div class="col-10">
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
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform213_Comment", "變更原因")%>
                        </div>
                        <div class="col-10">
                            <aspxform:XTextBox ID="txtComment" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <h2></h2>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" />
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" />
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" />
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
        agent.on({
            Submit: function (event, action, validationGroup, data, params_data, params) {

                var formData = data.FormData.FRM213;

                if (formData["TargetDB"] == '') {
                    alert('請選擇<%=PageLangs.Get("eform213_TargetDB", "變更DB")%>');
                    return false;
                }

                if (formData["DBUserID"] == '') {
                    alert('請輸入<%=PageLangs.Get("eform213_DBUserID", "DBA帳號")%>');
                    return false;
                }

                if (formData["Comment"] == '') {
                    alert('請輸入<%=PageLangs.Get("eform213_Comment", "變更原因")%>');
                    return false;
                }

                return true;
            }
        });
    </script>
</body>
</html>
