<%@ Page Language="C#" Inherits="BaseForm" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM049";
        var srv = new FRM049Service(_dbSrv);
        var _procSrv = new ProcessService();

        if (Request["tid"] != null)
        {
            hfDataTid.Value = Request["tid"].ToString();
            if (Request["pid"] != null)
            {
                hfDataPid.Value = Request["pid"].ToString();
            }
            hfBpStation.Value = GetBPstation();
        }

        hfloginUser.Value = LoginUser.UserID;

        // 多國語處理
        InitializeLang();

        lblChangeEmpName.XDataBind = lblChangeEmpName.GetBPMBindingString(masterTable);
        uctChangeReason.XDataBind = uctChangeReason.GetBPMBindingString(masterTable);
        hidEffectDate.XDataBind = lblEffectDate.GetBPMBindingString(masterTable);
        lblEffectDate.HiddenExpress = string.Format("javascript('GetEffectDate',{0})", hidEffectDate.XDataBind);
        lblOutCocodeName.XDataBind = lblOutCocodeName.GetBPMBindingString(masterTable);
        lblOutDeptName.XDataBind = lblOutDeptName.GetBPMBindingString(masterTable);
        lblNewCocodeName.XDataBind = lblNewCocodeName.GetBPMBindingString(masterTable);
        lblNewDeptName.XDataBind = lblNewDeptName.GetBPMBindingString(masterTable);
        lblOutLeaderEmpName.XDataBind = lblOutLeaderEmpName.GetBPMBindingString(masterTable);
        lblNewLeaderEmpName.XDataBind = lblNewLeaderEmpName.GetBPMBindingString(masterTable);
        lblOutDutyScript.XDataBind = lblOutDutyScript.GetBPMBindingString(masterTable);
        lblNewDutyScript.XDataBind = lblNewDutyScript.GetBPMBindingString(masterTable);
        hidOutDClass.XDataBind = lblOutDClass.GetBPMBindingString(masterTable);
        hidNewDClass.XDataBind = lblNewDClass.GetBPMBindingString(masterTable);
        lblOutJobTypeName.XDataBind = lblOutJobTypeName.GetBPMBindingString(masterTable);
        lblNewJobTypeName.XDataBind = lblNewJobTypeName.GetBPMBindingString(masterTable);
        rblIsPayrollChanged.XDataBind = rblIsPayrollChanged.GetBPMBindingString(masterTable);
        rblIsLongTermOversea.XDataBind = rblIsLongTermOversea.GetBPMBindingString(masterTable);
        rblIsReportToChairman.XDataBind = rblIsReportToChairman.GetBPMBindingString(masterTable);
        hidDestinationUserE.XDataBind = hidDestinationUserE.GetBPMBindingString(masterTable);

        var formData = GetFormData<Form049Data>();
        var groupChairman=_procSrv.GetBPRoleUser(formData.FRM049.NewCocode, "GroupChairman"); //集董

        //「是否需要經集團董事長簽核」選擇不需要，表單流程中有集團董事長，在集團董事長的前一個簽核者關卡顯示上呈按鈕
        if (formData.FRM049.HasReportToBtn == "true" && GetBPstation() == "D" && LoginUser.UserID.Equals(formData.FRM049.ReportToPreSigner))
        {
            uceFormApply.HasReportTo = false;
        }


        //目前簽核者為集團董事長(簽核角色：GroupChairman)，簽核按鈕顯示同意、瞭解和退件
        if (GetBPstation() == "G" && LoginUser.UserID.Equals(groupChairman))
        {
            uceFormApply.HasUnderstand = true;
        }
    }
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        uceFormHeader.FormName = PageLangs.Get("eform049_FormName", "職務異動簽呈");
        lblPayrollChanged_Exp.Text = PageLangs.Get("eform049_lblPayrollChanged_Exp", "是否需調整薪資或職務類別?");
        lblPayrollChanged_Exp1.Text = PageLangs.Get("eform049_lblPayrollChanged_Exp_1", "(若需調整，請會計部門提供薪資調整表)");
        lblLongTermOversea_Exp.Text = PageLangs.Get("eform049_lblLongOversea_Exp", "是否屬海外長期派駐?");
        lblLongTermOversea_Exp1.Text = PageLangs.Get("eform049_lblLongOversea_Exp_1", "(若是，由總公司購買前往派駐地機票)");
        foreach (ListItem listItem in rblIsPayrollChanged.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_PayrollChanged_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsLongTermOversea.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_LongOversea_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblIsReportToChairman.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform049_ReportToChairman_{0}", listItem.Value), listItem.Text);
        }
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform049_FormName", "職務異動簽呈")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform049.js?202409090001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <HEADER class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="true"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform049_ChangeEmpno", "異動人員")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblChangeEmpName" runat="server"></aspxform:XLabel>
                        </div>

                        
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform049_ChangeReason", "異動說明(原因)")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctChangeReason" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform049_ChangeEffectDate", "異動生效日")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblEffectDate" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidEffectDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder mt-4 bg-gray">
                        <div class="col-2"></div>
                        <div class="col-5 Border-right">
                            <%=PageLangs.Get("eform049_ChangeBefore", "異動前")%>
                        </div>
                        <div class="col-5">
                            <%=PageLangs.Get("eform049_ChangeAfter", "異動後")%>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform049_Unit", "單位")%>
                        </div>
                        <div class="col-5 ContentB Border-right text-start pl-2">
                            <aspxform:XLabel ID="lblOutCocodeName" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblOutDeptName" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-5 ContentB text-start pl-2">
                            <aspxform:XLabel ID="lblNewCocodeName" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblNewDeptName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform049_Leader", "上層主管")%>
                        </div>
                        <div class="col-5 ContentB Border-right text-start pl-2">
                            <aspxform:XLabel ID="lblOutLeaderEmpName" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-5 ContentB text-start pl-2">
                            <aspxform:XLabel ID="lblNewLeaderEmpName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform049_DutyScript", "職稱")%>
                        </div>
                        <div class="col-5 ContentB Border-right text-start pl-2">
                            <aspxform:XLabel ID="lblOutDutyScript" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-5 ContentB text-start pl-2">
                            <aspxform:XLabel ID="lblNewDutyScript" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform049_DutyClass", "職等")%>
                        </div>
                        <div class="col-5 ContentB Border-right text-start pl-2.5">
                            <aspxform:XLabel ID="lblOutDClass" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidOutDClass" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-5 ContentB text-start pl-2.5">
                            <aspxform:XLabel ID="lblNewDClass" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidNewDClass" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform049_JobType", "職務類別")%>
                        </div>
                        <div class="col-5 ContentB Border-right text-start pl-2">
                            <aspxform:XLabel ID="lblOutJobTypeName" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-5 ContentB text-start pl-2">
                            <aspxform:XLabel ID="lblNewJobTypeName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform049_Note", "注意事項")%>
                        </div>
                        <div class="col-10 ContentB">
                            <div class="row">
                                <div class="col-2">
                                    <aspxform:XRadioButtonList ID="rblIsPayrollChanged" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                        <asp:ListItem Value="true" Text="是"></asp:ListItem>
                                        <asp:ListItem Value="false" Text="否"></asp:ListItem>
                                    </aspxform:XRadioButtonList>
                                </div>
                                <div class="col-10 text-start">
                                    <aspxform:XLabel ID="lblPayrollChanged_Exp" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                                </div>
                                <div class="col-2"></div>
                                <div class="col-10 text-start">
                                   <aspxform:XLabel ID="lblPayrollChanged_Exp1" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                                </div>
                                <div class="col-2">
                                    <aspxform:XRadioButtonList ID="rblIsLongTermOversea" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                        <asp:ListItem Value="true" Text="是"></asp:ListItem>
                                        <asp:ListItem Value="false" Text="否"></asp:ListItem>
                                    </aspxform:XRadioButtonList>
                                </div>
                                <div class="col-10 text-start">
                                    <aspxform:XLabel ID="lblLongTermOversea_Exp" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                                </div>
                                <div class="col-2"></div>
                                <div class="col-10 text-start">
                                    <aspxform:XLabel ID="lblLongTermOversea_Exp1" runat="server" ForeColor="Blue" Font-Bold="true"></aspxform:XLabel>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray"">
                            <%=PageLangs.Get("eform049_IsReportToChairman_1", "是否需要經集團董事長簽核")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XRadioButtonList ID="rblIsReportToChairman" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                <asp:ListItem ID="Need" Value="true" Text="需要"></asp:ListItem>
                                <asp:ListItem Value="false" Text="不需要"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                    </div>
                    <aspxform:XTextBox ID="hidDestinationUserE" runat="server" HiddenInput="true"></aspxform:XTextBox>
                    <div class="col-12">
                        <h2 class="SubTitle"><%=PageLangs.Get("eform049_Desc", "說明事項")%>：
                        </h2>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("eform049_Exp1", "1.「是否需要經集團董事長簽核」選擇需要，需經集團董事長核准。")%>
                        </p>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("eform049_Exp2", "2.部門異動之簽核流程：發起人→會簽人員(若無則免)→移出部門主管(最高至事業本部總經理)→移入部門主管→發起人階層主管(最高至董事長)→集團董事長→人資處主管→會計處主管→人事承辦歸檔。")%>
                        </p>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("eform049_Exp3", "3.僅調整職務/職稱之簽核流程：部門主管發起→發起人階層主管(最高至董事長)→集團董事長→人資處主管→會計處主管→人事承辦歸檔。")%>
                        </p>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("eform049_Exp4", "4.人資處依異動生效日進行公告，若實際異動生效日變更，請務必知會移入/出部門主管、人資處主管、會計處主管。")%>
                        </p>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("eform049_Exp5", "5.海外人員異動，其駐外津貼發放或取消日以實際異動生效日為準。")%>
                        </p>
                    </div>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true" />
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" />
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
                <input type="hidden" id="hfDataPid" runat="server" />
                <input type="hidden" id="hfDataTid" runat="server" />
                <input type="hidden" id="hfBpStation" runat="server" />
                <input type="hidden" id="hfloginUser" runat="server" />
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
    <script type="text/javascript">
        TOPCO.FnsReady.push(function () {
            if ($("#Need input").is(":checked")) {
                /*$("#Need").removeClass("yz-xform-field-checkradio-item-wrap");*/
                $("#Need label").addClass("text-danger fw-bolder");
            }
        }); 
        valueText = {
            titleFolioText: '<%= PageLangs.Get("eform049_titleFolioText", "職務異動簽呈 - ")%>',

        };   
    </script>

</body>
</html>
