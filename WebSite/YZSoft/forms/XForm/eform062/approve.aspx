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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM062";
        var srv = new FRM062Service(_dbSrv);

        var formInfos = srv.GetForm(Request["tid"]);
        List<string> formlist = new List<string>();
        foreach(var item in formInfos)
        {
            formlist.Add("<a target='_blank' href=" + item.URL + ">" + item.FormName + "(" + item.Forminstid + ")" + "</a>");
        }
        lblAttachList.Text = string.Join("<br />", formlist);

        uceFormHeader.FormName = PageLangs.Get("eform062_FormName", "員工匯款明細");
        lblTopic.XDataBind = lblTopic.GetBPMBindingString(masterTable);
        hidScript.XDataBind = hidScript.GetBPMBindingString(masterTable);
        lblScript.Express = string.Format("javascript('GetScript',{0})", hidScript.XDataBind);
        if (Request["tid"] != null)
        {
            if (Request["pid"] != null)
            {
                hfDataPid.Value = Request["pid"].ToString();
            }
        }
        if (string.IsNullOrEmpty(hfDataPid.Value))
        {
            uceFormComment.Visible = false;
        }

        uctScript.XDataBind = uctScript.GetBPMBindingString(masterTable);//Sample Code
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
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm062_Topic", "主旨")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblTopic" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm062_Script", "說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblScript" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidScript" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <!-- Sample Code Start -->
                     <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm062_Script", "說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctScript" runat="server" />
                        </div>
                    </div>
                    <!-- Sample Code End -->
                    <div class="mt-4">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm062_UsereFormHistory", "附加表單")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblAttachList" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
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
                <input type="hidden" id="hfDataPid" runat="server">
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
                
        });
        var script = '';
        function GetScript() {
            var rows = agent.FormTablesByName['FRM062'].Rows;
            rows.forEach(function (row) {
                script += row['Script'];
            });
            return script.replace(/\r\n/g, '<br />');
        }
        </script>
    </form>
</body>
</html>
