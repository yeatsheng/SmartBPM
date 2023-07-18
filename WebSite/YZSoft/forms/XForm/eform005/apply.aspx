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
        var _procSrv = new ProcessService();
        var formData = GetFormData<Form005Data>();
        uceFormHeader.FormName = PageLangs.Get("eform005_FormName", "簽呈");
        lblApplyTypeTitle.Text = PageLangs.Get("eform005_ApplyType", "類別");
        lblTopicTitle.Text = PageLangs.Get("eform005_Topic", "主旨");
        lblContextTitle.Text = PageLangs.Get("eform005_Context", "說明");
        lblIsReportToChairmanTitle.Text = PageLangs.Get("eform005_IsReportToChairman", "上呈集團董事長");

        uctApproveType.CoCode = LoginUser.CoCode;
        uctApproveType.DeptNo = LoginUser.UserDeptNo;
        uctApproveType.EmpNo = LoginUser.UserID;
        if (!uctApproveType.HasApproveType())
        {
            divApproveType.Visible = false;
            hidIsShowApproveType.Value = "false";
        }
        hidFormName.Value = PageLangs.Get("eform005_FormName", "簽呈");

        uctApproveType.BindTable = masterTable;
        ddlApplyType.XDataBind = ddlApplyType.GetBPMBindingString(masterTable);
        hidApplyTypeName.XDataBind = hidApplyTypeName.GetBPMBindingString(masterTable);
        txtTopic.XDataBind = txtTopic.GetBPMBindingString(masterTable);
        txtContext.XDataBind = txtContext.GetBPMBindingString(masterTable);
        rblIsReportToChairman.XDataBind = rblIsReportToChairman.GetBPMBindingString(masterTable);
        lblApplyTypeTip.XDataBind = lblApplyTypeTip.GetBPMBindingString(masterTable);
        hidTipTitleKey.XDataBind = hidTipTitleKey.GetBPMBindingString(masterTable);
        lblApplyTypeTip.HiddenExpress = string.Format("javascript('ApplyTypeValueChange',{0})", ddlApplyType.XDataBind);
        hidTipTitleKey.HiddenExpress = string.Format("javascript('ApplyTypeValueChange1',{0})", ddlApplyType.XDataBind);
        hidApplyTypeName.Express = string.Format("javascript('ApplyTypeChange',{0})", ddlApplyType.XDataBind);
        hidApplyTypeName.HiddenExpress = string.Format("javascript('ApplyTypeChange',{0})", ddlApplyType.XDataBind);

        var applytype = srv.GetApplyType(LoginUser.CoCode);
        ddlApplyType.Items.Add(new ListItem("", ""));
        foreach (var item in applytype)
        {
            ListItem listitem = new ListItem(item.ApplyTypeName, item.ApplyType);
            var applytypetip = !string.IsNullOrEmpty(item.ApplyTypeTip) ? item.ApplyTypeTip : "";
            var tiptitlekey = !string.IsNullOrEmpty(item.TipTitleKey) ? item.TipTitleKey : "";
            listitem.Attributes.Add("applytypetip", PageLangs.Get(tiptitlekey, applytypetip));
            listitem.Attributes.Add("tiptitlekey", tiptitlekey);
            listitem.Attributes.Add("titlekey", item.TitleKey);
            ddlApplyType.Items.Add(listitem);
        }

        //類別選單多語化
        foreach (ListItem listItem in ddlApplyType.Items)
        {
            if (!string.IsNullOrEmpty(listItem.Attributes["titlekey"]))
                listItem.Text = PageLangs.Get(listItem.Attributes["titlekey"], listItem.Text);
        }
        foreach (ListItem listItem in rblIsReportToChairman.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform005_ReportToChairman_{0}", listItem.Value), listItem.Text);
        }

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        var groupChairman=_procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        hidGroupChairman.Value = groupChairman;

        ucSelectCoSign.DialogBtnText = PageLangs.Get("EForm005_staff unit", "會簽幕僚單位");
        ucSelectCoSign.DialogSource = srv.GetCoSign(LoginUser.CoCode);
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
    <script src="../../scripts/eForm/eform005.js?20230607001"></script>

    <style>
        .ddlhei {
            height: 38px;
        }
    </style>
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
                    <div class="mt-4">
                        <div id="divApproveType" class="row TBborder" runat="server">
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
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblApplyTypeTitle" runat="server"></aspxform:XLabel>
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
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" HasOption="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <div class="col-12">
                            <h2 class="SubTitle"><%=PageLangs.Get("eform005_Desc", "注意事項：")%>
                            </h2>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform005_Exp1", "本表單屬機密性文件，表單之申請人及其階層主管方可列印/複製內容/附檔，會簽人員等需列印或複製本表單者，敬請 提報[機密文件複製申請表]申請，感謝配合。")%>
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
                <input type="hidden" id="hidFormName" runat="server">
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidIsShowApproveType" runat="server" />
                <input type="hidden" id="hidGroupChairman" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                return applyDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                return applyDoTransaction(data);
            }

            TOPCO.FnsReady.push(function () {
                TOPCO.lockRejectForm();
                if (YZSoft.LoginUser.CoCode.startsWith('Z') || YZSoft.LoginUser.CoCode.startsWith('T0')) {
                    $("#rblIsReportToChairman_1").attr("checked", true);
                }
            });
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
        </script>
    </form>
</body>
</html>
