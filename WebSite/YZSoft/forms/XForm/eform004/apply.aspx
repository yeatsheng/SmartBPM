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
        uceFormHeader.FormName = PageLangs.Get("eform004_FormName", "請假單");
        lblEmpTitle.Text = PageLangs.Get("eform004_Emp", "員工");
        lblReplaceEmpTitle.Text = PageLangs.Get("eform004_ReplaceEmp", "【代填】");

        if (LoginUser.CoCode.StartsWith("T") || LoginUser.CoCode.StartsWith("Z"))
        {
            T1.Visible = true;
            T2.Visible = true;
            T3.Visible = true;
            T4.Visible = true;
            TZ1.Visible = true;
            TZ2.Visible = true;
            N1.Visible = false;
            N2.Visible = false;
            Z3.Visible = false;
            HRDescData.Visible = false;
            if (LoginUser.CoCode.StartsWith("Z"))
            {
                Z3.Visible = true;
                T3.Visible = false;
            }
        }
        else
        {
            T1.Visible = false;
            T2.Visible = false;
            T3.Visible = false;
            T4.Visible = false;
            TZ1.Visible = false;
            TZ2.Visible = false;
            N1.Visible = true;
            N2.Visible = true;
            Z3.Visible = false;
            HRDescData.Visible = true;
            var TscData = srv.getTSC(LoginUser.CoCode);
            HRDescData.InnerText = PageLangs.Get("eform004_Exp3_1", "3.累計時數請假區為及時紀錄，若您要申請婚假/喪假，請先聯絡 人事: ") + TscData.FirstOrDefault().CnName + PageLangs.Get("eform004_Exp3_2", " ， 分機: ") + TscData.FirstOrDefault().Telephone + PageLangs.Get("eform004_Exp3_3", " 設定。");
        }

        ddlStartH.Items.Add(new ListItem("",""));
        ddlStartM.Items.Add(new ListItem("",""));
        for(var i=0;i<24;i++)
            ddlStartH.Items.Add(new ListItem(i.ToString("00"),i.ToString()));
        for(var i=0;i<60;i++)
            ddlStartM.Items.Add(new ListItem(i.ToString("00"),i.ToString()));
        ddlEndH.Items.Add(new ListItem("", ""));
        ddlEndM.Items.Add(new ListItem("",""));
        for(var i=0;i<24;i++)
            ddlEndH.Items.Add(new ListItem(i.ToString("00"),i.ToString()));
        for(var i=0;i<60;i++)
            ddlEndM.Items.Add(new ListItem(i.ToString("00"),i.ToString()));


        var CoWorkdata = srv.getCoWorkList(LoginUser.UserID, LoginUser.UserName);
        ddlEmpno.DataSource = CoWorkdata;
        ddlEmpno.DataBind();
        ddlEmpno.SelectedValue = LoginUser.UserID;

        ddlEmpno.XDataBind = ddlEmpno.GetBPMBindingString(masterTable);
        ddlProject_id.XDataBind = ddlProject_id.GetBPMBindingString(masterTable);
        lblReplaceEmpTitle.HiddenExpress = string.Format("javascript('ReplaceEmpValueChange',{0})", ddlEmpno.XDataBind);
        lblSmempname.HiddenExpress = string.Format("javascript('ProjectValueChange',{0})", ddlProject_id.XDataBind);
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform004_FormName", "請假單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform004.js?20250519001"></script>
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
                            <aspxform:XTextBox ID="hidEmpGUID" runat="server" HiddenInput="true"></aspxform:XTextBox>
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
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm004_LeaveType", "假別")%>
                        </div>
                        <div class="col-10 ContentB d-flex justify-content-between align-items-center">
                            <aspxform:XDropDownList ID="ddlLeaveType" DataValueField="Code" DataTextField="Name" runat="server" CssClass="w-50"></aspxform:XDropDownList>
                            <a href=""><%=PageLangs.Get("EForm004_LeaveRegular", "請假相關規定")%></a>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm004_Start", "開始日期時間")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDateTimePicker ID="dtpStartDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <aspxform:XRadioButtonList ID="rblStartTime" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" Text="全天"></asp:ListItem>
                                <asp:ListItem Value="2" Text="上午"></asp:ListItem>
                                <asp:ListItem Value="3" Text="下午"></asp:ListItem>
                                <asp:ListItem Value="4" Text="其他"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <div style="width: 5%">
                                <aspxform:XDropDownList ID="ddlStartH" runat="server" CssClass="w-10"></aspxform:XDropDownList>
                            </div>
                            ：
                            <div style="width: 5%">
                                <aspxform:XDropDownList ID="ddlStartM" runat="server" CssClass="w-10"></aspxform:XDropDownList>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm004_End", "結束日期時間")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDateTimePicker ID="dtpEndDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <aspxform:XRadioButtonList ID="rblEndTime" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" Text="全天"></asp:ListItem>
                                <asp:ListItem Value="2" Text="上午"></asp:ListItem>
                                <asp:ListItem Value="3" Text="下午"></asp:ListItem>
                                <asp:ListItem Value="4" Text="其他"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <div style="width: 5%">
                                <aspxform:XDropDownList ID="ddlEndH" runat="server" CssClass="w-10"></aspxform:XDropDownList>
                            </div>
                            ：
                            <div style="width: 5%">
                                <aspxform:XDropDownList ID="ddlEndM" runat="server" CssClass="w-10"></aspxform:XDropDownList>
                            </div>
                        </div>
                    </div>
                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <div class="col-12">
                            <h2 class="SubTitle"><%=PageLangs.Get("eform004_Desc", "備註")%>：
                            </h2>
                            <p class="ListText font-red" id="T1" runat="server"><span>1.</span>
                                <%=PageLangs.Get("eform004_ExpT1", "所有休假需事先申請，除『病假』或遇緊急狀況時，得於當日口頭告知主管，並在三個工作日內補請。")%>
                            </p>
                            <p class="ListText font-red" id="T2" runat="server"><span>2.</span>
                                <%=PageLangs.Get("eform004_ExpT2", "未依規定請假者為[曠職]。")%>
                            </p>
                            <p class="ListText font-red" id="T3" runat="server"><span>3.</span>
                                <%=PageLangs.Get("eform004_ExpT3", "年假以半日為最小計算單位，年假剩餘時數不足4小時者，得以剩餘時數一次請完。")%>
                            </p>
                            <p class="ListText font-red" id="Z3" runat="server"><span>3.</span>
                                <%=PageLangs.Get("eform004_ExpZ3", "年假以半日為一申請單位。")%>
                            </p>
                            <p class="ListText font-red" id="T4" runat="server"><span>4.</span>
                                <%=PageLangs.Get("eform004_ExpT4", "職務代理人得為同部門同工作性質同仁或主管。")%>
                            </p>
                            <p class="ListText font-red">
                                <span id="N1" runat="server">1.</span><span id="TZ1" runat="server">5.</span>
                                <%=PageLangs.Get("eform004_Exp1", "歸檔作業由人事經辦人收件匣收到後立即執行(若遇例假日則順延至上班第一日執行)。若請假表單在人事經辦人尚未歸檔前時需變更或取消，發起人務必通知人事單位「退件」後，再重起簽核流程。")%>
                            </p>
                            <p class="ListText font-red">
                                <span id="N2" runat="server">2.</span><span id="TZ2" runat="server">6.</span>
                                <%=PageLangs.Get("eform004_Exp2", "請注意！「歸檔」後將自動連接人事系統統計請假時數。若請假需變更或取消，發起人需填寫「銷假單」變更。")%>
                            </p>
                            <p class="ListText font-red" runat="server" id="HRDescData"></p>
                        </div>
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

        });
            validateMsg = {
                ChooseProj: '<%= PageLangs.Get("eform004_validate_chooseproj","請依需要選擇專案...") %>',
            };
        </script>
    </form>
</body>
</html>
