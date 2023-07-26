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
        var masterTable = "FRM118";
        var srv = new FRM118Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform118_FormName", "B2B新增帳號申請單");

        lblB2BNameTitle.Text = PageLangs.Get("eform118_B2BName", "公司/網域名稱");
        txtB2BName.XDataBind = txtB2BName.GetBPMBindingString(masterTable);

        lblB2BUrlTitle.Text = PageLangs.Get("eform118_B2BUrl", "B2B網址");
        txtB2BUrl.XDataBind = txtB2BUrl.GetBPMBindingString(masterTable);

        lblAccountNameTitle.Text = PageLangs.Get("eform118_AccountName", "帳號總號");
        txtAccountName.XDataBind = txtAccountName.GetBPMBindingString(masterTable);
        lblSubAccountNameTitle.Text = PageLangs.Get("eform118_SubAccountName", "個別帳號");
        txtSubAccountName.XDataBind = txtSubAccountName.GetBPMBindingString(masterTable);

        lblContactEmpTitle.Text = PageLangs.Get("eform118_ContactEmp", "窗口員工");
        lblContactEmailTitle.Text = PageLangs.Get("eform118_ContactEmail", "窗口Email");

        lblPassCanChangeTitle.Text = PageLangs.Get("eform118_PassCanChange", "密碼能變更");

        lblPassLengthTitle.Text = PageLangs.Get("eform118_PassLength", "密碼長度");
        lblPassLengthSubTitle.Text = PageLangs.Get("eform118_PassLengthSub", "個字元");
        lblPassUpdateFreqTitle.Text = PageLangs.Get("eform118_PassUpdateFreq", "密碼更新頻率");



        lblPassFormatTitle.Text = PageLangs.Get("eform118_PassFormat", "密碼格式");
        lblNowPasswordTitle.Text = PageLangs.Get("eform118_NowPassword", "現有密碼");
        txtNowPassword.XDataBind = txtNowPassword.GetBPMBindingString(masterTable);

        lblPersonalUseTitle.Text = PageLangs.Get("eform118_PersonalUse", "帳號使用性質");
        lblRemarksTitle.Text = PageLangs.Get("eform118_Remarks", "備註");

        lblWorkScopeItemIDTitle.Text = PageLangs.Get("eform118_WorkScopeItemID", "窗口申請執行之作業範圍(可複選)");

        //lblApplyTypeTip.HiddenExpress = string.Format("javascript('ApplyTypeValueChange',{0})", ddlApplyType.XDataBind);


        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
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
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform118.js?20230607001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <div class="mt-4 mb-4">
                        <%--XLabel--%>
                        <%--公司/網域名稱--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblB2BNameTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtB2BName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--B2B網址--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblB2BUrlTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtB2BUrl" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--帳號總號--%> 
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblAccountNameTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XTextBox ID="txtAccountName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                            <%--個別帳號--%>
                            <div class="col-2 Title bg-gray ">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblSubAccountNameTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XTextBox ID="txtSubAccountName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--窗口人員--%>  
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblContactEmpTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <%--<aspxform:XTextBox ID="XTextBox2" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                            </div>
                            <%--窗口Email--%>
                            <div class="col-2 Title bg-gray ">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblContactEmailTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XLabel ID="lblContactEmail" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--密碼能變更--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblPassCanChangeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblPassCanChange" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y" Text="能"></asp:ListItem>
                                    <asp:ListItem Value="N" Text="不能"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <%--<aspxform:XTextBox ID="XTextBox2" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                            </div>
                        </div>
                        <%--密碼長度--%> 
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblPassLengthTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XTextBox ID="txtPassLength" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-2"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblPassLengthSubTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <%--密碼更新頻率--%>
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblPassUpdateFreqTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XTextBox ID="txtPassUpdateFreq" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--密碼格式--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblPassFormatTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XTextBox ID="txtPassFormat" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-2"></aspxform:XTextBox>
                            </div>
                            <%--現有密碼--%>
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblNowPasswordTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XTextBox ID="txtNowPassword" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                        <%--帳號使用性質--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblPersonalUseTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="XRadioButtonList1" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="A" Text="公司共用"></asp:ListItem>
                                    <asp:ListItem Value="B" Text="單位共用"></asp:ListItem>
                                    <asp:ListItem Value="C" Text="個人使用"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                <%--<aspxform:XTextBox ID="XTextBox2" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                            </div>
                        </div>
                        <%--備註--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <%--<span class="font-red">*</span>--%>
                                <aspxform:XLabel ID="lblRemarksTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtRemarks" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--窗口申請執行之作業範圍(可複選)--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblWorkScopeItemIDTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <%--一、接收、確認/回覆資訊--%>
                            <div class="col-5 ContentB">
                                <aspxform:XLabel ID="XLabel4" runat="server"></aspxform:XLabel>
                                <aspxform:XRadioButtonList ID="XRadioButtonList2" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" Text="帳號 / 密碼管理"></asp:ListItem>
                                    <asp:ListItem Value="2" Text="報價 / 議價/ 投標"></asp:ListItem>
                                    <asp:ListItem Value="3" Text="訂單"></asp:ListItem>
                                    <asp:ListItem Value="4" Text="交期 / 出貨"></asp:ListItem>
                                    <asp:ListItem Value="5" Text="發票 / 貨款"></asp:ListItem>
                                    <asp:ListItem Value="6" Text="庫存"></asp:ListItem>
                                    <asp:ListItem Value="7" Text="品管"></asp:ListItem>
                                    <asp:ListItem Value="8" Text="客訴"></asp:ListItem>
                                    <asp:ListItem Value="9" Text="技術 / 研發"></asp:ListItem>
                                    <asp:ListItem Value="10" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            </div>
                            <%--二、查詢資訊”--%>
                            <div class="col-5 ContentB">
                                <aspxform:XLabel ID="XLabel5" runat="server"></aspxform:XLabel>
                                <aspxform:XRadioButtonList ID="XRadioButtonList3" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" Text="帳號 / 密碼管理"></asp:ListItem>
                                    <asp:ListItem Value="2" Text="報價 / 議價/ 投標"></asp:ListItem>
                                    <asp:ListItem Value="3" Text="訂單"></asp:ListItem>
                                    <asp:ListItem Value="4" Text="交期 / 出貨"></asp:ListItem>
                                    <asp:ListItem Value="5" Text="發票 / 貨款"></asp:ListItem>
                                    <asp:ListItem Value="6" Text="庫存"></asp:ListItem>
                                    <asp:ListItem Value="7" Text="品管"></asp:ListItem>
                                    <asp:ListItem Value="8" Text="客訴"></asp:ListItem>
                                    <asp:ListItem Value="9" Text="技術 / 研發"></asp:ListItem>
                                    <asp:ListItem Value="10" Text="其他"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            </div>
                        </div>


                    </div>





                    <div class="mt-4 mb-4">
                        <%--XTextBox--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="XLabel2" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtEIPAnnounceContent" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--XTextBoxMultiLine--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="XLabel3" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="XTextBox1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Rows="5" CssClass="w-100" TextMode="MultiLine"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--單選--%>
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
                        <%--下拉選單--%>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="XLabel1" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <div class="row w-100">
                                    <div class="col-12">
                                        <aspxform:XDropDownList ID="ddlApplyType" runat="server" CssClass="ddlhei"></aspxform:XDropDownList>
                                        <aspxform:XTextBox ID="hidApplyTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </div>
                                    <div id="divExp" class="col-12 mt-2 text-start d-none">
                                        <aspxform:XLabel ID="lblApplyTypeTip" CssClass="font-red" runat="server"></aspxform:XLabel>
                                        <aspxform:XTextBox ID="hidTipTitleKey" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidFormName" runat="server">
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return applyDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return applyDoTransaction(data);
            }

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                TOPCO.lockRejectForm();
                validateMsg = {
                    uctApproveTypeValue: '<%= PageLangs.Get("eform021_validate_uctApproveType","請選擇簽核類別！") %>',
                    uctProjValue: '<%= PageLangs.Get("eform021_validate_uctProj","請選擇專案案號！") %>',
                    ddlApplyTypeValue: '<%= PageLangs.Get("eform005_validate_ddlApplyType","類別為必填！") %>',
                    txtTopicValue: '<%= PageLangs.Get("eform005_validate_txtTopic","主旨為必填！") %>',
                    txtContextValue: '<%= PageLangs.Get("eform005_validate_txtContext","說明為必填！") %>',
                    rblIsReportToChairmanValue: '<%= PageLangs.Get("eform005_validate_rblIsReportToChairman","上呈集團董事長為必填！") %>',
                    CosignUserIndexOfValue: '<%= PageLangs.Get("eform005_validate_CosignUserIndexOf","會簽人員請勿填寫階層主管,以免重複簽核!") %>',
                    ApplyType_3: '<%= PageLangs.Get("eform005_validate_applytype_3","類別為\"組織異動\"，請上傳相關附加檔案，謝謝!") %>',
                    ApplyType_4: '<%= PageLangs.Get("eform005_validate_applytype_4","類別為\"職務授權及代理人辦法\"，請上傳相關附加檔案，謝謝!") %>',
                };
            });
        </script>
    </form>
</body>
</html>
