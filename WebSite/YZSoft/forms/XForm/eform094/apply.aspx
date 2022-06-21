<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/eform094/UcHint.ascx" TagPrefix="uc3" TagName="UcHint" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var BindDB = "BPMFORMDBConnString";
        var BindTable = "FRM094";

        uceFormHeader.FormName = PageLangs.Get("eform094_FormName", "公告申請表");
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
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
                        <div class="col-2B"><%= PageLangs.Get("eform094_label_1","申請性質") %></div>
                        <div class="col-10" style="background: #ddd;"></div>
                        <div class="col-2">
                            <%= PageLangs.Get("eform094_label_2","公告範圍：") %>
                        </div>
                        <div class="col-2">
                            <aspxform:XDropDownList ID="XDropDownList1" runat="server"></aspxform:XDropDownList>
                        </div>
                        <div class="col-2">
                            <%= PageLangs.Get("eform094_label_3","申請類型：") %>
                        </div>
                        <div class="col-2">
                            <aspxform:XDropDownList ID="XDropDownList2" runat="server"></aspxform:XDropDownList>
                        </div>
                        <div class="col-4">
                            <cc1:AutoComplete ID="AutoComplete1" runat="server"></cc1:AutoComplete>
                        </div>
                    </div>

                    <h2></h2>
                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" />
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" />
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" />

                    <uc3:UcHint runat="server" ID="UcHint" />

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

</body>
</html>
