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
        var masterTable = "FRM031";
        var srv = new FRM031Service(_dbSrv);
        var formData = GetFormData<Form031Data>();
        uceFormHeader.FormName = PageLangs.Get("eform031_FormName", "電腦程式需求單");
        hidAcceptDate.Text = DateTime.Now.ToString("yyyy/MM/dd");

        ddlSystemId.DataSource = srv.GetSystem(LoginUser.CoCode);
        ddlSystemId.DataBind();
        ddlSystemId.Items.Insert(0, "");
        ddlFrequencyType.DataSource = srv.GetFrequency();
        ddlFrequencyType.DataBind();
        ddlFrequencyType.Items.Insert(0, "");

        ddlSystemId.XDataBind = ddlSystemId.GetBPMBindingString(masterTable);
        hidSystemName.XDataBind = hidSystemName.GetBPMBindingString(masterTable);
        rblRequireClass.XDataBind = rblRequireClass.GetBPMBindingString(masterTable);
        hidRequireClassName.XDataBind = hidRequireClassName.GetBPMBindingString(masterTable);
        ddlFrequencyType.XDataBind = ddlFrequencyType.GetBPMBindingString(masterTable);
        hidFrequency.XDataBind = hidFrequency.GetBPMBindingString(masterTable);
        txtFrequency.XDataBind = txtFrequency.GetBPMBindingString(masterTable);
        dtpFinishDate.XDataBind = dtpFinishDate.GetBPMBindingString(masterTable);
        txtGist.XDataBind = txtGist.GetBPMBindingString(masterTable);
        txtRequireList.XDataBind = txtRequireList.GetBPMBindingString(masterTable);
        txtBenefit.XDataBind = txtBenefit.GetBPMBindingString(masterTable);
        hidAcceptDate.XDataBind = hidAcceptDate.GetBPMBindingString(masterTable);


        hidSystemName.Express = string.Format("javascript('SystemValueChange',{0})", ddlSystemId.XDataBind);
        hidSystemName.HiddenExpress = string.Format("javascript('SystemValueChange',{0})", ddlSystemId.XDataBind);
        hidRequireClassName.Express = string.Format("javascript('RequireClassValueChange',{0})", rblRequireClass.XDataBind);
        hidRequireClassName.HiddenExpress = string.Format("javascript('RequireClassValueChange',{0})", rblRequireClass.XDataBind);
        hidFrequency.Express = string.Format("javascript('FrequencyTypeValueChange',{0})", ddlFrequencyType.XDataBind);
        hidFrequency.HiddenExpress = string.Format("javascript('FrequencyTypeValueChange',{0})", ddlFrequencyType.XDataBind);

        foreach (ListItem listItem in ddlSystemId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform031_System_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in ddlFrequencyType.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm031_Frequency_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblRequireClass.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm031_Require_{0}", listItem.Value), listItem.Text);
        }

        txtFrequency.HiddenExpress = string.Format("javascript('isHidetxtFrequency',{0})", ddlFrequencyType.XDataBind);

        lblSystemTitle.Text = PageLangs.Get("EForm031_SysClass", "系統類別");
        lblrblRequireClassTitle.Text = PageLangs.Get("EForm031_Require", "需求種類");
        lblFrequencyTitle.Text = PageLangs.Get("EForm031_Frequency", "使用頻率");
        lblGistTitle.Text = PageLangs.Get("EForm031_Gist", "主旨");
        lblRequireListTitle.Text = PageLangs.Get("EForm031_RequireList", "需求說明");
        lblBenefitTitle.Text = PageLangs.Get("EForm031_Benefit", "效益說明");
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform031_FormName", "電腦程式需求單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform031.min.js?20241216001"></script>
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
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblSystemTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                             <aspxform:XDropDownList ID="ddlSystemId" DataValueField="SystemId" DataTextField="SystemName" runat="server" CssClass="w-100"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidSystemName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblrblRequireClassTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XRadioButtonList ID="rblRequireClass" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="0" Text="新增程式"></asp:ListItem>
                                <asp:ListItem Value="1" Text="修改程式" Selected="True"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <aspxform:XTextBox ID="hidRequireClassName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblFrequencyTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDropDownList ID="ddlFrequencyType" DataValueField="TypeId" DataTextField="TypeText" runat="server" CssClass="w-25"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidFrequency" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtFrequency" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-50 pl-2"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_FinishDate", "期望完成日")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDateTimePicker ID="dtpFinishDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <aspxform:XTextBox ID="hidAcceptDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblGistTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtGist" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" MaxLength="100"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblRequireListTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRequireList" runat="server" Rows="6" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" MaxLength="1000"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblBenefitTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10">
                            <div class="row ContentB">
                                <div class="col-12 TableText">
                                    <span class="font-red"><%=PageLangs.Get("EForm031_BenefitText", "請說明此需求預定達成的效益")%></span>
                                </div>
                                <div class="col-12">
                                    <aspxform:XTextBox ID="txtBenefit" runat="server" Rows="6" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <div class="col-12">
                            <h2 class="SubTitle"><%=PageLangs.Get("eform031_Desc", "注意事項")%>：
                            </h2>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform031_Exp1", "1.請申請人員填寫需求說明，並於程式完成後，驗收時填寫驗收意見。")%>
                            </p>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform031_Exp2", "2.處理與影響說明，請程式設計人員詳實填寫。")%>
                            </p>
                        </div>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                return applyDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                return applyDoTransaction(data);
            }
            TOPCO.FnsReady.push(function () {
                TOPCO.lockRejectForm();
            });
            validateMsg = {
                ddlSystemValue: '<%= PageLangs.Get("eform031_validate_ddlSystem","請選擇系統類別") %>',
                rblRequireClassValue: '<%= PageLangs.Get("eform031_validate_rblRequireClass","請選擇需求種類") %>',
                ddlFrequencyValue: '<%= PageLangs.Get("eform031_validate_ddlFrequency","請選擇使用頻率") %>',
                txtFrequencyValue: '<%= PageLangs.Get("eform031_validate_txtFrequency","請填入選項【其他】的說明") %>',
                txtGistValue: '<%= PageLangs.Get("eform031_validate_txtGist","請填寫主旨") %>',
                txtRequireListValue: '<%= PageLangs.Get("eform031_validate_txtRequireList","請填寫需求說明") %>',
                txtBenefitValue: '<%= PageLangs.Get("eform031_validate_txtBenefit","請填寫效益說明") %>',
                CosignUserIndexOfValue: '<%= PageLangs.Get("eform031_validate_CosignUserIndexOf","提醒，您選擇的會簽人員包含階層主管，請確認是否仍要會簽？") %>',
                gistMaxLen: '<%= PageLangs.Get("eform031_validate_gistMaxLen","主旨的輸入上限為100，您目前的輸入為：") %>',
                requireListMaxLen: '<%= PageLangs.Get("eform031_validate_requireListMaxLen","需求說明的輸入上限為1000，您目前的輸入為：") %>'
            };
        </script>
    </form>
</body>
</html>
