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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM005";
        var srv = new FRM005Service(_dbSrv);
        var _procSrv = new ProcessService();
        var formData = GetFormData<Form005Data>();
        uceFormHeader.FormName = PageLangs.Get("eform005_FormName", "簽呈");

        uctApproveType.CoCode = formData.APP_EFORM_COMMON.Cocode;
        uctApproveType.DeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO;
        uctApproveType.EmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo;
        if (!uctApproveType.HasApproveType())
        {
            divApproveType.Visible = false;
        }
        uctApproveType.BindTable = masterTable;
        lblApplyTypeName.XDataBind = lblApplyTypeName.GetBPMBindingString(masterTable);
        lblTopic.XDataBind = lblTopic.GetBPMBindingString(masterTable);
        uctContext.XDataBind = uctContext.GetBPMBindingString(masterTable);
        rblIsReportToChairman.XDataBind = rblIsReportToChairman.GetBPMBindingString(masterTable);

        //各關卡是否開放同意及瞭解鈕
        var groupChairman=_procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var chairman=_procSrv.GetBPRoleUser("A", "Chairman");
        var authoritydirector=_procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "AuthorityDirector");
        var bpStation = GetBPstation();
        if (Request["pid"] != null)
        {
            if (LoginUser.UserID.Equals(groupChairman) && (!formData.APP_EFORM_COMMON.Cocode.Equals("A") && (!formData.APP_EFORM_COMMON.ApplyDeptNO.Equals("00G00") || !formData.APP_EFORM_COMMON.ApplyDeptNO.Equals("000D0") || !formData.APP_EFORM_COMMON.ApplyDeptNO.Equals("00G50")))
            && (!formData.APP_EFORM_COMMON.Cocode.Equals("J07") || !formData.APP_EFORM_COMMON.Cocode.Equals("J10") || !formData.APP_EFORM_COMMON.Cocode.Equals("J17") || !formData.APP_EFORM_COMMON.Cocode.Equals("J18")))
            {
                uceFormApply.HasUnderstand = true;
                uceFormApply.HasApprove = false;
            }
            if (bpStation.Equals("B") || bpStation.Equals("F"))
            {
                uceFormApply.HasUnderstand = true;
            }
            if ((formData.APP_EFORM_COMMON.Cocode.Equals("H") || formData.APP_EFORM_COMMON.Cocode.Equals("H01") || formData.APP_EFORM_COMMON.Cocode.Equals("P")) && bpStation.Equals("A") && (LoginUser.UserID.Equals(chairman) || LoginUser.UserID.Equals(authoritydirector)))
            {
                uceFormApply.HasUnderstand = true;
            }
        }

        //在集團董事長的前一個簽核者關卡，上呈集團董事長勾選不需要時，顯示上呈按鈕
        if (bpStation.Equals("A") && LoginUser.UserID.Equals(srv.ReportToPreSigner(formData, LoginUser)) && formData.FRM005.IsReportToChairman.Equals("N"))
        {
            uceFormApply.HasReportTo = true;
            hidIsReportToChairman.Value = "NO"; //送件的狀態判斷，送件略過集董
        }

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }

        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
        hidGroupChairman.Value = groupChairman;
        foreach (ListItem listItem in rblIsReportToChairman.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform005_ReportToChairman_{0}", listItem.Value), listItem.Text);
        }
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
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <div class="mt-4">
                        <div id="divApproveType" class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm021_ApproveType", "簽核類別")%>
                            </div>
                            <div class="col-10 ContentB">
                                <uc3:ucApproveType ID="uctApproveType" runat="server" ReadOnly="true" />
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("eform005_ApplyType", "類別")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblApplyTypeName" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("eform005_Topic", "主旨")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblTopic" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("eform005_Context", "說明")%>
                            </div>
                            <div class="col-10 ContentB">
                                <uc3:ucHtmlText ID="uctContext" runat="server" />
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("eform005_IsReportToChairman", "上呈集團董事長")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblIsReportToChairman" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                    <asp:ListItem Value="Y" Text="需要"></asp:ListItem>
                                    <asp:ListItem Value="N" Text="不需要"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            </div>
                        </div>
                    </div>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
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
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidIsReportToChairman" runat="server">
                <input type="hidden" id="hidGroupChairman" runat="server">
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            $(document).ready(function () {
                var tid = TOPCO.getUrlParams().tid;

                if (tid === undefined) return;

                var applyempno = ''; //發起人
                var ownerA = []; //階層主管簽核人或代理人
                var handlerA = []; //階層主管處理人
                var postData = { taskid: tid };
                $.ajax({
                    type: 'Post',
                    url: '../../Handlers/Shared.ashx?method=SignHistory',
                    async: true,
                    data: JSON.stringify(postData),
                    success: function (result) {
                        try {
                            var data = TOPCO.jsonStringToObj(result);
                            if (data.success !== undefined && !data.success) {
                                alert(data.errorMessage);
                                return;
                            }
                            $.each(data, function (k, v) {
                                if (v.NodeName === '開始')
                                    applyempno = v.OwnerAccount;
                                if (v.NodeName.indexOf('階層主管') !== -1) {
                                    ownerA.push(v.OwnerAccount);
                                    handlerA.push(v.HandlerAccount);
                                    if (v.AgentAccount !== undefined && v.AgentAccount !== '' && v.AgentAccount !== null) {
                                        ownerA.push(v.AgentAccount);
                                    }
                                }
                                   
                                //在收件匣開啟
                                if (v.StepID !== undefined && v.StepID !== '' && v.StepID !== null) {
                                    //發起人、階層主管(原本簽核人和代理人)
                                    if ((applyempno === YZSoft.LoginUser.Account) || (ownerA.indexOf(YZSoft.LoginUser.Account) !== -1)) {
                                        //權限開放
                                        TOPCO.allowFormCopy(true);
                                        TOPCO.allowFormReadFiles(true);
                                        TOPCO.allowFormReadForm(true);
                                    }
                                    else {
                                        //權限鎖定
                                        TOPCO.allowFormCopy();
                                        TOPCO.allowFormReadFiles();
                                        TOPCO.allowFormReadForm();
                                    }
                                }
                                //在其他非收件匣的匣開啟
                                else {
                                    //發起人、階層主管處理人
                                    if ((applyempno === YZSoft.LoginUser.Account) || (handlerA.indexOf(YZSoft.LoginUser.Account) !== -1)) {
                                        //權限開放
                                        TOPCO.allowFormCopy(true);
                                        TOPCO.allowFormReadFiles(true);
                                        TOPCO.allowFormReadForm(true);
                                    }
                                    else {
                                        //權限鎖定
                                        TOPCO.allowFormCopy();
                                        TOPCO.allowFormReadFiles();
                                        TOPCO.allowFormReadForm();
                                    }
                                }
                            });
                        } catch (e) {
                            console.log(e);
                            return;
                        }
                    },
                    error: function (jqXHR, textStatus, errorThrown) {
                        returnData = null;
                        return;
                    }
                });               
            });
		TOPCO.FnBeforeDraft = function (data) {
            return applyDoTransaction(data);
		}

        TOPCO.FnBeforeSubmit = function (data, action) {
            return applyDoTransaction(data, action);
        }
		
		TOPCO.FnsReady.push(function () {
            if ($('#rblIsReportToChairman_0').is(':checked')) {
                $('#rblIsReportToChairman_0').parent().find('label').addClass('font-red fw-bolder');
            }
            $('#rblIsReportToChairman_0').parent().parent().parent().parent().parent().removeClass('yz-xform-field-disabled');
        });
        </script>
    </form>
</body>
</html>
