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
        uceFormHeader.FormName = PageLangs.Get("eform031_FormName", "電腦程式需求單");

        ddlSystemName.DataSource = srv.GetSystem(LoginUser.CoCode);
        ddlSystemName.DataBind();
        ddlSystemName.Items.Insert(0, "");
        ddlFrequency.DataSource = srv.GetFrequency();
        ddlFrequency.DataBind();
        ddlFrequency.Items.Insert(0, "");

        ddlSystemName.XDataBind = ddlSystemName.GetBPMBindingString(masterTable);
        rblRequireClassName.XDataBind = rblRequireClassName.GetBPMBindingString(masterTable);
        ddlFrequency.XDataBind = ddlFrequency.GetBPMBindingString(masterTable);
        dtpFinishDate.XDataBind = dtpFinishDate.GetBPMBindingString(masterTable);
        txtGist.XDataBind = txtGist.GetBPMBindingString(masterTable);
        txtRequireList.XDataBind = txtRequireList.GetBPMBindingString(masterTable);
        txtBenefit.XDataBind = txtBenefit.GetBPMBindingString(masterTable);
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
    <script src="../../scripts/eForm/eform031.js"></script>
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
                            <%=PageLangs.Get("EForm031_System", "系統類別")%>
                        </div>
                        <div class="col-10 ContentB">
                             <aspxform:XDropDownList ID="ddlSystemName" DataValueField="SystemId" DataTextField="SystemName" runat="server" CssClass="w-100"></aspxform:XDropDownList>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_RequireClass", "需求種類")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XRadioButtonList ID="rblRequireClassName" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="0" Text="新增程式"></asp:ListItem>
                                <asp:ListItem Value="1" Text="修改程式"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm031_Frequency", "使用頻率")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDropDownList ID="ddlFrequency" DataValueField="TypeId" DataTextField="TypeText" runat="server" CssClass="w-25"></aspxform:XDropDownList>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_FinishDate", "期望完成日")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDateTimePicker ID="dtpFinishDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm031_Gist", "主旨")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtGist" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm031_RequireList", "需求說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRequireList" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm031_Benefit", "效益說明")%>
                        </div>
                        <div class="col-10">
                            <div class="row pt-2">
                                <div class="col-12">
                                    <span class="font-red"><%=PageLangs.Get("EForm031_BenefitText", "請說明此需求預定達成的效益")%></span>
                                </div>
                            </div>
                            <div class="row pt-2 pl-2 pr-2 pb-2">
                                <div class="col-12">
                                    <aspxform:XTextBox ID="txtBenefit" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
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
            
            };
        </script>
    </form>
</body>
</html>
