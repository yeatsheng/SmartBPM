<%@ Page Language="C#" Inherits="BaseForm" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        uceFormHeader.FormName = PageLangs.Get("eform049_FormName", "職務異動簽呈");
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title>職務異動簽呈</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <HEADER class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="false"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <h2></h2>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_Emp", "異動人員")%>
                        </div>
                        <div class="col-2">
                            <%=PageLangs.Get("eform049_ChangeReason", "公司別")%>：
                        </div>
                        <div class="col-3">                         
                            <cc1:AutoComplete ID="atcAttachForm" runat="server" ValueField="FormInstID" TextField="Folio"></cc1:AutoComplete>
                        </div>
                         <div class="col-2">
                             <%=PageLangs.Get("eform049_ChangeReason", "姓名(工號)")%>：
                        </div>
                        <div class="col-3">                            
                            <cc1:AutoComplete ID="AutoComplete1" runat="server" ValueField="FormInstID" TextField="Folio"></cc1:AutoComplete>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_ChangeReason", "異動說明")%>
                        </div>
                        <div class="col-10">
                            <aspxform:XTextBox ID="txtChangeReason" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("eform049_EffectDate", "異動生效日")%>
                        </div>
                        <div class="col-10">
                            <aspxform:XDateTimePicker ID="dtpEffectDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                    </div>
                    <h2></h2>
                    <div class="row">
                        <div class="col-2B">
                            
                        </div>
                        <div class="col-5">
                            <%=PageLangs.Get("eform049_Before", "異動前")%>
                        </div>
                        <div class="col-5">
                            <%=PageLangs.Get("eform049_After", "異動後")%>
                        </div>
                    </div>
                    <h2></h2>
                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false"/>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false"/>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false"/>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                    <uc3:uceFormApply ID="uceFormApply" runat="server" />
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>

<script>
    debugger;
</script>
</body>
</html>
