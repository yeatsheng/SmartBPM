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
        var d1Table = "FRM118_D1";
        var srv = new FRM118Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform118_FormName", "B2B新增帳號申請單");
        hidFormName.Value = PageLangs.Get("eform118_FormName", "B2B新增帳號申請單");
        lblB2BNameTitle.Text = PageLangs.Get("eform118_B2BName", "公司/網域名稱");
        lblB2BName.XDataBind = lblB2BName.GetBPMBindingString(masterTable);

        lblB2BUrlTitle.Text = PageLangs.Get("eform118_B2BUrl", "B2B網址");
        lblB2BUrl.XDataBind = lblB2BUrl.GetBPMBindingString(masterTable);

        lblAccountNameTitle.Text = PageLangs.Get("eform118_AccountName", "帳號總號");
        lblAccountName.XDataBind = lblAccountName.GetBPMBindingString(masterTable);
        lblSubAccountNameTitle.Text = PageLangs.Get("eform118_SubAccountName", "個別帳號");
        lblSubAccountName.XDataBind = lblSubAccountName.GetBPMBindingString(masterTable);

        //窗口人員
        lblContactEmpTitle.Text = PageLangs.Get("eform118_ContactEmp", "窗口人員");
        hidContactEmpNo.XDataBind = hidContactEmpNo.GetBPMBindingString(masterTable);
        lblContactEmpName.XDataBind = lblContactEmpName.GetBPMBindingString(masterTable);

        lblContactEmailTitle.Text = PageLangs.Get("eform118_ContactEmail", "窗口Email");
        lblContactEmail.XDataBind = lblContactEmail.GetBPMBindingString(masterTable);

        lblPassCanChangeTitle.Text = PageLangs.Get("eform118_PassCanChange", "密碼能變更");
        rblPassCanChange.XDataBind = rblPassCanChange.GetBPMBindingString(masterTable);
        rblPassCanChange.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassCanChange_{0}", 1), "能"), "1"));
        rblPassCanChange.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassCanChange_{0}", 0), "不能"), "0"));

        lblPassLengthTitle.Text = PageLangs.Get("eform118_PassLength", "密碼長度");
        lblPassLengthSubTitle.Text = PageLangs.Get("eform118_PassLengthSub", "個字元");
        lblPassLength.XDataBind = lblPassLength.GetBPMBindingString(masterTable);

        lblPassUpdateFreqTitle.Text = PageLangs.Get("eform118_PassUpdateFreq", "密碼更新頻率");
        lblPassUpdateFreqName.XDataBind = lblPassUpdateFreqName.GetBPMBindingString(masterTable);

        lblPassFormatTitle.Text = PageLangs.Get("eform118_PassFormat", "密碼格式");
        lblPassFormatName.XDataBind = lblPassFormatName.GetBPMBindingString(masterTable);
        hidPassFormat.XDataBind = hidPassFormat.GetBPMBindingString(masterTable);

        lblPersonalUseTitle.Text = PageLangs.Get("eform118_PersonalUse", "帳號使用性質");
        rblPersonalUse.XDataBind = rblPersonalUse.GetBPMBindingString(masterTable);
        hidPersonalUseName.XDataBind = hidPersonalUseName.GetBPMBindingString(masterTable); //不取消載入後資料會被清空
        rblPersonalUse.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassFormat_{0}", "A"), "公司共用"), "A"));
        rblPersonalUse.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassFormat_{0}", "B"), "單位共用"), "B"));
        rblPersonalUse.Items.Add(new ListItem(PageLangs.Get(string.Format("eform118_PassFormat_{0}", "C"), "個人使用"), "C"));

        lblRemarksTitle.Text = PageLangs.Get("eform118_Remarks", "備註");
        lblRemarks.XDataBind = lblRemarks.GetBPMBindingString(masterTable);

        ///取得窗口申請執行之作業範圍
        lblWorkScopeItemIDTitle.Text = PageLangs.Get("eform118_WorkScopeItem", "窗口申請執行之作業範圍(可複選)");

        hidWorkScopeID1.Text = "1";
        lblWorkScopeName1.Text = PageLangs.Get("eform118_WorkScopeItem1", "一、接收、確認/回覆資訊");
        hidWorkScopeID2.Text = "2";
        lblWorkScopeName2.Text = PageLangs.Get("eform118_WorkScopeItem2", "二、查詢資訊");

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
        Bind(srv);//資料綁定autoComplete
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    /// 
    private void Bind(FRM118Service srv)
    {
        string eformID = "118";

        ///取得窗口申請執行之作業範圍
        string workScopeID1 = hidWorkScopeID1.Text;
        System.Data.DataTable dtWorkScopeSource_1 = new System.Data.DataTable();
        dtWorkScopeSource_1 = srv.GetWorkScope(workScopeID1, eformID);
        if (dtWorkScopeSource_1.Rows.Count > 0)
        {
            for (int i = 0; i < dtWorkScopeSource_1.Rows.Count; i++)
            {
                dtWorkScopeSource_1.Rows[i]["WorkScopeItemName"] = PageLangs.Get(string.Format("eform118_WorkScopeItemID1_{0}", i + 1), dtWorkScopeSource_1.Rows[i]["WorkScopeItemName"].ToString());
            }
        }
        rptWorkScope1.DataSource = dtWorkScopeSource_1;
        rptWorkScope1.DataBind();

        string workScopeID2 = hidWorkScopeID2.Text;
        System.Data.DataTable dtWorkScopeSource_2 = new System.Data.DataTable();
        dtWorkScopeSource_2 = srv.GetWorkScope(workScopeID2, eformID);
        if (dtWorkScopeSource_2.Rows.Count > 0)
        {
            for (int i = 0; i < dtWorkScopeSource_2.Rows.Count; i++)
            {
                dtWorkScopeSource_2.Rows[i]["WorkScopeItemName"] = PageLangs.Get(string.Format("eform118_WorkScopeItemID2_{0}", i + 1), dtWorkScopeSource_2.Rows[i]["WorkScopeItemName"].ToString());
            }
        }
        rptWorkScope2.DataSource = dtWorkScopeSource_2;
        rptWorkScope2.DataBind();

    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform118.js?20230607005"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->

                    <div class="mt-4 mb-4">
                        <%--公司/網域名稱--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblB2BNameTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblB2BName" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--B2B網址--%>
                        <div class="row TBborder pl-0 pr-0" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblB2BUrlTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-8 ContentB">
                                <aspxform:XLabel ID="lblB2BUrl" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--帳號總號--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblAccountNameTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XLabel ID="lblAccountName" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <%--個別帳號--%>
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblSubAccountNameTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XLabel ID="lblSubAccountName" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--窗口人員--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblContactEmpTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XTextBox ID="hidContactEmpNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblContactEmpName" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                            <%--窗口Email--%>
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblContactEmailTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XLabel ID="lblContactEmail" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--密碼能變更--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblPassCanChangeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblPassCanChange" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                </aspxform:XRadioButtonList>
                            </div>
                        </div>
                        <%--密碼長度--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblPassLengthTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XLabel ID="lblPassLength" runat="server" CssClass="text-break"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblPassLengthSubTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <%--密碼更新頻率--%>
                            <div class="col-2 Title bg-gray ">
                                <%--<span class="fnt-red">*</span>--%>
                                <aspxform:XLabel ID="lblPassUpdateFreqTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XLabel ID="lblPassUpdateFreqName" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--密碼格式--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblPassFormatTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblPassFormatName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidPassFormat" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>

                        <%--帳號使用性質--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblPersonalUseTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB align-items-center">
                                <aspxform:XRadioButtonList ID="rblPersonalUse" runat="server" RepeatDirection="Horizontal" Enabled="false" RepeatLayout="Flow" CssClass="AutpoRadioList">
                                </aspxform:XRadioButtonList>
                                <aspxform:XTextBox ID="hidPersonalUseName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--備註--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblRemarksTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblRemarks" runat="server" CssClass="text-break"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--窗口申請執行之作業範圍(可複選)--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblWorkScopeItemIDTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <%--一、接收、確認/回覆資訊--%>
                            <div class="col-5 ContentB">
                                <div class="col-12 text-left pl-0">
                                    <aspxform:XTextBox ID="hidWorkScopeID1" runat="server" HiddenInput="true">1</aspxform:XTextBox>
                                    <aspxform:XLabel ID="lblWorkScopeName1" runat="server">一、接收、確認/回覆資訊</aspxform:XLabel>
                                    <asp:Repeater ID="rptWorkScope1" runat="server">
                                        <HeaderTemplate>
                                            <table>
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <tr>
                                                <td class="align-middle text-left" style="padding-left: 5px">
                                                    <div class="form-check form-check-inline d-flex align-items-center ">
                                                        <input class="form-check-input" type="checkbox" id='<%# "cbxWorkScope1_" + Container.ItemIndex %>'
                                                            name='<%# "cbxWorkScope1_" + Container.ItemIndex %>' value='<%# Eval("WorkScopeItemID") %>' />
                                                        <label class="mr-2" for='<%# "cbxWorkScope1_" + Container.ItemIndex %>'><%# Eval("WorkScopeItemName") %></label>
                                                    </div>
                                                </td>
                                            </tr>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                            </table>
                                        </FooterTemplate>
                                    </asp:Repeater>
                                </div>
                            </div>
                            <%--二、查詢資訊”--%>
                            <div class="col-5 ContentB">
                                <div class="col-12 text-left pl-0">
                                    <aspxform:XTextBox ID="hidWorkScopeID2" runat="server" HiddenInput="true">2</aspxform:XTextBox>
                                    <aspxform:XLabel ID="lblWorkScopeName2" runat="server">二、查詢資訊</aspxform:XLabel>
                                    <asp:Repeater ID="rptWorkScope2" runat="server">
                                        <HeaderTemplate>
                                            <table>
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <tr>
                                                <td class="align-middle text-left" style="padding-left: 5px">
                                                    <div class="form-check form-check-inline  d-flex align-items-center">
                                                        <input class="form-check-input" type="checkbox" id='<%# "cbxWorkScope2_" + Container.ItemIndex %>' name='<%# "cbxWorkScope2_" + Container.ItemIndex %>' value='<%# Eval("WorkScopeItemID") %>' />
                                                        <label class="mr-2" for='<%# "cbxWorkScope2_" + Container.ItemIndex %>'><%# Eval("WorkScopeItemName") %></label>
                                                    </div>
                                                </td>
                                            </tr>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                            </table>
                                        </FooterTemplate>
                                    </asp:Repeater>
                                </div>
                            </div>
                        </div>
                    </div>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <%--   <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>--%>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>

                    <h2 class="SubTitle"><%= PageLangs.Get("eform118_label_SubTitle","注意事項：") %></h2>
                    <p class="ListText font-red"><%= PageLangs.Get("eform118_label_ListText1","1.本表單僅適用於公司首次建立新的客戶供應商B2B帳號。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform118_label_ListText2","2.可至客戶供應商B2B帳號查詢平台，查詢已建立之帳號。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform118_label_ListText3","3.請確認客戶供應商B2B網站對密碼更新之要求。若無規定，密碼更新頻率請設定六個月。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform118_label_ListText4","4.本表單經申請人發起歸檔後，窗口員工方可於B2B帳號查詢平台取得密碼。") %></p>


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
        <style>
            .AutpoRadioList {
                display: flex;
                flex-wrap: wrap;
                gap: 10px;
            }
        </style>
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
                validateMsg = {

                    txtB2BNameValue: '<%= PageLangs.Get("eform118_validate_txtB2BName","公司/網域名稱為必填！") %>',
                    txtB2BUrlValue: '<%= PageLangs.Get("eform118_validate_txtB2BUrl","B2B網址為必填！") %>',
                    txtAccountNameValue: '<%= PageLangs.Get("eform118_validate_txtAccountName","帳號總號為必填！") %>',
<%--                    txtSubAccountNameValue: '<%= PageLangs.Get("eform118_validate_txtSubAccountName","個別帳號為必填！") %>',--%>
                    atcContactValue: '<%= PageLangs.Get("eform118_validate_atcContact","窗口人員為必填！") %>',
                    rblPassCanChangeValue: '<%= PageLangs.Get("eform118_validate_ rblPassCanChange","密碼能變更為必填！") %>',

                    txtPassLengthValue: '<%= PageLangs.Get("eform118_validate_txtPassLength","密碼長度為必填！") %>',
                    txtPassLengthErrorValue: '<%= PageLangs.Get("eform118_validate_txtPassLengthError","密碼長度必須為不小於8的正整數") %>',
                    ddlPassUpdateFreqValue: '<%= PageLangs.Get("eform118_validate_ddlPassUpdateFreq","密碼更新頻率為必填！") %>',


                    ddlPassFormatValue: '<%= PageLangs.Get("eform118_validate_ddlPassFormat","密碼格式為必填！") %>',
                    txtNowPasswordValue: '<%= PageLangs.Get("eform118_validate_txtNowPassword","現有密碼為必填！") %>',
                    rblPersonalUseValue: '<%= PageLangs.Get("eform118_validate_rblPersonalUse","帳號使用性質為必填！") %>',

                    cb1WorkScopeIDValue: '<%= PageLangs.Get("eform118_validate_cblWorkScopeID","窗口申請執行之作業範圍(可複選)為必填！") %>',
                    cb1WorkScopeNameValue: '<%= PageLangs.Get("eform118_validate_cb1WorkScopeNameValue","請填寫其他選項欄位") %>',


                    accountError: '<%= PageLangs.Get("eform118_validate_accountError","該用戶已經存在，不用再發起申請！") %>',
                    IsNaNValue: '<%= PageLangs.Get("eform118_validate_IsNaNValue","密碼長度需為數字！") %>',
                    txtB2BUrlRegexValue: '<%= PageLangs.Get("eform118_validate_txtB2BUrlRegexValue","B2B網址格式不正確") %>',

                };
                //初始化WorkScopeItemName
                init_txtWorkScopeItemName('1');
                init_txtWorkScopeItemName('2');
                //載入暫存資料
                if (agent['FormTablesByName']['FRM118'].Rows.length > 0) {
                    if (agent['FormTablesByName']['FRM118'].Rows[0].PassCanChange == '0') {
                        $('#lblPassLengthSubTitle').addClass('d-none');
                    }
                }
                if (agent['FormTablesByName']['FRM118_D1'].Rows.length > 0) {
                    init_WorkScopeItemData(agent['FormTablesByName']['FRM118_D1'].Rows, true);
                }
                $("input:radio[name^='rblPassCanChange']").closest('table').removeClass('yz-xform-field-disabled');
                $("input:radio[name^='rblPersonalUse']").closest('table').removeClass('yz-xform-field-disabled');
                //$('#txtWorkScopeItemName1').prop('disabled', true);//鎖定
                //$('#txtWorkScopeItemName2').prop('disabled', true);//鎖定
            });
        </script>
    </form>
</body>
</html>
