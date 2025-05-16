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
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM004";
        var srv = new FRM004Service(_dbSrv);
        var formData = GetFormData<Form004Data>();
        uceFormHeader.FormName = PageLangs.Get("eform004_FormName", "請假卡");
        lblEmpTitle.Text = PageLangs.Get("eform004_Emp", "員工");
        lblReplaceEmpTitle.Text=PageLangs.Get("eform004_ReplaceEmp", "【代填】");

        var CoWorkdata = srv.getCoWorkList(LoginUser.UserID);
        ddlEmpno.DataSource = CoWorkdata;
        ddlEmpno.DataBind();

        var LeaveTypeData = srv.getLeaveType(LoginUser.UserID);
        ddlLeaveType.DataSource = LeaveTypeData;
        ddlLeaveType.DataBind();
        ddlLeaveType.Items.Insert(0, "");


        var projdata = srv.GetProject(LoginUser.UserID);
        if (projdata.Any())
        {
            ddlProject_id.DataSource = projdata;
            ddlProject_id.DataBind();
            ddlProject_id.Items.Insert(0, PageLangs.Get("eform004_ProjectSelect", "請依需要選擇專案..."));
        }
        else
        {
            divproj.Visible = false;
            divsmepme.Visible = false;
        }

        ddlProject_id.XDataBind = ddlProject_id.GetBPMBindingString(masterTable);
        ddlEmpno.XDataBind = ddlEmpno.GetBPMBindingString(masterTable);
        lblSmempname.HiddenExpress = string.Format("javascript('ProjectValueChange',{0})", ddlProject_id.XDataBind);
        lblReplaceEmpTitle.HiddenExpress = string.Format("javascript('ReplaceEmpValueChange',{0})", ddlEmpno.XDataBind);
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform004_FormName", "請假卡")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform004.min.js?20250509001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="A"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblEmpTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDropDownList ID="ddlEmpno" DataValueField="code" DataTextField="cnName" runat="server" CssClass="w-15"></aspxform:XDropDownList>
                            <aspxform:XLabel ID="lblReplaceEmpTitle" runat="server" CssClass="font-red"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidEmpnamec" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder" id="divproj" runat="server">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm004_Project", "專案資訊")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDropDownList ID="ddlProject_id" DataValueField="PROJNO" DataTextField="PROJNAME" runat="server" CssClass="w-75"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidProject_idc" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder" id="divsmepme" runat="server">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm004_Smemp", "工地主任")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblSmempname" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidSmempno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm004_Pmemp", "專案經理")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblPmempname" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidPmempno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder" runat="server">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm004_LeaveType", "假別")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDropDownList ID="ddlLeaveType" DataValueField="Code" DataTextField="Name" runat="server" CssClass="w-50"></aspxform:XDropDownList>
                        </div>
                    </div>
                    <div class="mt-4">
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
            $('#ddlEmpno select').val(YZSoft.LoginUser.Account);
        });
        </script>
    </form>
</body>
</html>
