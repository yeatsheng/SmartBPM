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
        var masterTable = "FRM005";
        var srv = new FRM005Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform005_FormName", "簽呈");
        lblTopicTitle.Text = PageLangs.Get("eform005_Topic", "主旨");
        lblContextTitle.Text = PageLangs.Get("eform005_Context", "說明");
        lblIsReportToChairmanTitle.Text = PageLangs.Get("eform005_IsReportToChairman", "上呈集團董事長");

        var applytype = srv.GetApplyType(LoginUser.CoCode);
        ddlApplyTpye.Items.Add(new ListItem("",""));
        foreach(var item in applytype)
        {
            ListItem listitem = new ListItem(item.ApplyTypeName, item.ApplyType);
            listitem.Attributes.Add("applytypetip", item.ApplyTypeTip);
            listitem.Attributes.Add("tiptitlekey", item.TipTitleKey);
            listitem.Attributes.Add("titlekey", item.TitleKey);
            ddlApplyTpye.Items.Add(listitem);
        }
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform005.js"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <div class="mt-4">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm021_ApproveType", "簽核類別")%>
                            </div>
                            <div class="col-10 ContentB">
                                <uc3:ucApproveType ID="uctApproveType" runat="server" ReadOnly="false" />
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("eform005_ApplyTpye", "類別")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="ddlApplyTpye" runat="server"></aspxform:XDropDownList>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblTopicTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtTopic" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblContextTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtContext" runat="server" Rows="8" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblIsReportToChairmanTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsReportToChairman" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y" Text="需要"></asp:ListItem>
                                    <asp:ListItem Value="N" Text="不需要"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            </div>
                        </div>
                    </div>                  
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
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
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
		}
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
        });
    </script>
    </form>
</body>
</html>
