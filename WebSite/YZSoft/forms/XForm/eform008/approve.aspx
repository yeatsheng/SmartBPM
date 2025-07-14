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
        var bpStation = GetBPstation();

        var masterTable = "FRM008";
        var srv = new FRM008Service(_dbSrv);
        var _procSrv = new ProcessService();
        var formData = GetFormData<Form008Data>();
        uceFormHeader.FormName = PageLangs.Get("eform008_FormName", "出勤補登單");
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董

        lblEmpname.XDataBind = lblEmpname.GetBPMBindingString(masterTable, colName: "empnamec");
        lblRegreason.XDataBind = lblRegreason.GetBPMBindingString(masterTable, colName: "regreasonname");
        lblTempcardno.XDataBind = lblTempcardno.GetBPMBindingString(masterTable, colName: "tempcardno");
        uctObject.XDataBind = uctObject.GetBPMBindingString(masterTable, colName: "object");
        uctReasonlist.XDataBind = uctReasonlist.GetBPMBindingString(masterTable, colName: "reasonlist");
        lblAttester.XDataBind = lblAttester.GetBPMBindingString(masterTable, colName: "attestername");
        lblProj.XDataBind = lblProj.GetBPMBindingString(masterTable, colName: "projno");
        lblProjname.XDataBind = lblProjname.GetBPMBindingString(masterTable, colName: "projname");
        lblSM.XDataBind = lblSM.GetBPMBindingString(masterTable, colName: "smempname");
        lblPM.XDataBind = lblPM.GetBPMBindingString(masterTable, colName: "pmempname");
        lblPM.XDataBind = lblPM.GetBPMBindingString(masterTable, colName: "pmempname");
        lblPM.XDataBind = lblPM.GetBPMBindingString(masterTable, colName: "pmempname");

        hidDelayed.XDataBind = hidDelayed.GetBPMBindingString(masterTable, colName: "isdelayed");
        hidHRFinish.XDataBind = hidHRFinish.GetBPMBindingString(masterTable, colName: "isHRFinish");
        hidDF.XDataBind = hidDF.GetBPMBindingString(masterTable, colName: "DestinationUserF");

        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
            hidDestinationUserF.Value = formData.FRM008.DestinationUserF;
            hidGroupChairman.Value = groupChairman;
        }

        //在集團董事長的前一個簽核者關卡顯示上呈按鈕
        if (formData.FRM008.DestinationUserF != null)
        {
            if ((bpStation.Equals("F") && LoginUser.UserID.Equals(srv.ReportToPreSigner(formData))))
            {
                uceFormApply.HasReportTo = true;
                hidIsReportToChairman.Value = "NO"; //送件的狀態判斷，送件略過集董
            }
        }

        PageInit(srv);
    }
    private void PageInit(FRM008Service srv)
    {
        var formData = GetFormData<Form008Data>();
        var cocode = formData.FRM008.CoCode;
        var fixedCocode = formData.APP_EFORM_COMMON.Cocode.Length == 1 ? formData.APP_EFORM_COMMON.Cocode + "XX" : formData.APP_EFORM_COMMON.Cocode;

        hidCocode.Value = cocode;
        divIsAgent.Visible = formData.FRM008.empno != formData.APP_EFORM_COMMON.ApplyEmpNo;
        divIsDelayed.Visible = formData.FRM008.isdelayed == "Y";

        var regdate = formData.FRM008.regreason.IndexOf("201") > -1 ? string.Format("{0} {1} {2}", formData.FRM008.regdates, PageLangs.Get("eform008_To", "至"), formData.FRM008.regdatee) : formData.FRM008.regdates;
        lblRegdate.Text = regdate;
        lblIsCrossday.Text = formData.FRM008.iscrossday == "1" ? PageLangs.Get("eform008_Crossday_Title", "跨天班或休息日加班") : "";

        var regreason = formData.FRM008.regreason;
        divObject.Visible = regreason.IndexOf("201") > -1;
        divAttester.Visible = regreason.IndexOf("1002") > -1;
        divTempcardTitle.Visible = regreason.IndexOf("203") > -1;
        divTempcard.Visible = regreason.IndexOf("203") > -1;
        if (formData.FRM008.otherreasonno == "1")
        {
            lblTempcardTitle.Text = PageLangs.Get("eform008_TempCard", "臨時卡卡號");
        }
        if (formData.FRM008.otherreasonno == "2")
        {
            lblTempcardTitle.Text = PageLangs.Get("eform008_SystemError", "系統異常");
        }

        var regtime = string.Empty;
        if (!string.IsNullOrEmpty(formData.FRM008.worktimes))
        {
            regtime += PageLangs.Get("eform008_Worktimes", "上班") + " " + formData.FRM008.worktimes + " ";
        }
        if (!string.IsNullOrEmpty(formData.FRM008.resttimes))
        {
            regtime += PageLangs.Get("eform008_Resttimes", "休息開始") + " " + formData.FRM008.resttimes + " ";
        }
        if (!string.IsNullOrEmpty(formData.FRM008.resttimee))
        {
            regtime += PageLangs.Get("eform008_Resttimee", "休息結束") + " " + formData.FRM008.resttimee + " ";
        }
        if (!string.IsNullOrEmpty(formData.FRM008.worktimee))
        {
            regtime += PageLangs.Get("eform008_Worktimee", "下班") + " " + formData.FRM008.worktimee + " ";
        }
        lblRegtime.Text = regtime;

        var monthRegCount = new List<string>();
        var regReasons = srv.GetAttendanceReasons(fixedCocode);
        foreach (var regReason in regReasons)
        {
            var splitRegdates = formData.FRM008.regdates.Split('/');
            var regCount = srv.GetMonthRegCount(regReason.Code, formData.FRM008.empno, splitRegdates[0], splitRegdates[1]);
            if (regCount != "0")
            {
                monthRegCount.Add(string.Format("{0}:{1}{2}", regReason.Name, regCount, PageLangs.Get("eform008_Times", "次")));
            }
        }
        if (monthRegCount.Count() > 0)
        {
            lblRegCount.Text = string.Join(", ", monthRegCount);
        }
        else
        {
            lblRegCount.Text = PageLangs.Get("eform008_No_RegCount", "當月無任何補登記錄");
        }

        var project = formData.FRM008.projno;
        divProject.Visible = !string.IsNullOrEmpty(formData.FRM008.projno);
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform008_FormName", "出勤補登單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform008.js?20250611001"></script>
    <style type="text/css">
        .rule {
            margin-top: 1rem;
            color: red;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="true"></uc3:uceFormHeader>
            </header>
            <setion class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="A" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <div class="mt-4"></div>
                    <div class="row TBborder divEmpList">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform008_Empno", "員工")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblEmpname" runat="server"></aspxform:XLabel>
                            <div runat="server" id="divIsAgent">
                                <p class="TableText font-red" style="margin-top: 5px"><%=PageLangs.Get("eform008_Agent_Title", "【代填】")%></p>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform008_RegDate", "補登日期")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblRegdate" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblIsCrossday" runat="server"></aspxform:XLabel>
                            <div runat="server" id="divIsDelayed">
                                <p class="TableText font-red" style="margin-top: 5px"><%=PageLangs.Get("eform008_Delayed_Remark", "【逾期補登】(需簽核至總經理層級)")%></p>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform008_RegTime", "補登類別時間")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblRegtime" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform008_RegReason", "補登原因")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblRegreason" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray" id="divTempcardTitle" runat="server">
                            <aspxform:XLabel ID="lblTempcardTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-4 ContentB" id="divTempcard" runat="server">
                            <aspxform:XLabel ID="lblOtherreason" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblTempcardno" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div runat="server" id="divObject" class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform008_Object", "公務洽辦對象")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctObject" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform008_RegCount_Title", "當月補登次數")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblRegCount" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform008_Reasonlist", "原因說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctReasonlist" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder" id="divAttester" runat="server">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform008_Attester", "證明同仁")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblAttester" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div runat="server" id="divProject">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("eform008_ProjectInfo", "專案資訊")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblProj" runat="server"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblProjname" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("eform008_SM_Title", "工地主任(SM)")%>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XLabel ID="lblSM" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("eform008_PM_Title", "專案經理(PM)")%>
                            </div>
                            <div class="col-4 ContentB">
                                <aspxform:XLabel ID="lblPM" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                    </div>
                    <div class="rule" runat="server" id="divRule_T">
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_T_1", "1. 因公務未刷上班牌者，需於前一日填寫。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_T_2", "2. 若補登原因為（忘打卡），請申請人按『送件』，即會出現指定人員之選項，可由此選定證明同仁。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_T_3", "3. 忘打卡者無論發生幾次都要補登，不影響考勤之忘打卡次數每月以兩次為限，自第三次起，扣事假二小時，第四次，扣事假二小時，共計四小時，依次類推。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_T_4", "4. 出勤補登單超過5個工作日（從發生之日起）還未發出者，視為曠職。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_T_5", "5. \"逾期補登\"簽核主管需簽至總經理層級。")%></p>
                    </div>
                    <div class="rule" runat="server" id="divRule_Z">
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_Z_1", "1. 因公務未刷上班卡者，除特殊情形：外須於前一日填寫。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_Z_2", "2. 因公務未刷下班卡者，除特殊情形：外須於翌日內填寫，逾期視同忘打卡。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_Z_3", "3. 忘打卡者無論發生幾次都要補登，不影響考勤之忘打卡次數每月以兩次為限，自第三次起，每次記遲到或早退一次，並扣事假一小時。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_Z_4", "4. 出勤補登單超過5個工作日（從發生之日起）還未發出者，視為曠職。")%></p>
                    </div>
                    <div class="rule" runat="server" id="divRule">
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_1", "1. 除部門主管（含）以上人員、另有簽呈核准免刷卡者，或上班地點無刷卡機裝置而另行規定者外，所有員工上下班均應按規定刷卡，無論任何原因未能按規定時間刷卡，或因疏忽忘刷卡者，須於三個工作日內填寫【出勤補登單】，由直屬部門主管簽核證明後登錄銷案；若逾期補登，則須由總經理層級核准，再由人資單位歸檔登錄。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_2", "2. 出勤補登事由填寫說明:")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_2_1a", "(1)公務:上班日因業務需要(含公出、實習、支援及遷調服務單位或地點)未能按規定時間刷卡")%></p>
                        <p class="ListText font-red" style="margin-left: 2rem;"><%=PageLangs.Get("eform008_Rule_2_1b", "因公務而需一次補登多日上下班卡者，應於【出勤補登單】述明事由，並比照請假日數之簽核權限核准登錄銷案。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_2_2", "(2)加班:非上班日因業務需要(含公出、實習、支援及遷調服務單位或地點) 未能按規定時間刷卡")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_2_3a", "(3)忘刷卡:")%></p>
                        <p class="ListText font-red" style="margin-left: 2rem;"><%=PageLangs.Get("eform008_Rule_2_3b", "須尋求一位證明同仁在【出勤補登單】上證明，再經由直屬部門主管簽核證明後登錄銷案。")%></p>
                        <p class="ListText font-red" style="margin-left: 2rem;"><%=PageLangs.Get("eform008_Rule_2_3c", "忘刷卡之次數每月不得超過二次，超過即無法補登，必須依規定請假。")%></p>
                        <p class="ListText font-red" style="margin-left: 2rem;"><%=PageLangs.Get("eform008_Rule_2_3d", "忘刷卡之次數當年度不得超過十次，超過即無法補登，必須依規定請假。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_2_4", "(4)其他:非以上之原因而未能按規定時間刷卡者，請詳填其原因說明。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_3", "3. 未依規定刷卡又未於時限內完成出勤補登或請假者，視同曠職。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_4", "4. 因忘刷卡、其他事由之出勤補登不得列入全勤。")%></p>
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
            </setion>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidIsReportToChairman" runat="server">
                <input type="hidden" id="hidGroupChairman" runat="server">
                <input type="hidden" id="hidDestinationUserF" runat="server">
                <input type="hidden" id="hidCocode" runat="server">
                <aspxform:XTextBox ID="hidDelayed" runat="server" HiddenInput="true"></aspxform:XTextBox>
                <aspxform:XTextBox ID="hidHRFinish" runat="server" HiddenInput="true"></aspxform:XTextBox>
                <aspxform:XTextBox ID="hidDF" runat="server" HiddenInput="true"></aspxform:XTextBox>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                return approveDoTransaction(data);
            }
            TOPCO.FnBeforeSubmit = function (data, action) {
                return approveDoTransaction(data, action);
            }
            TOPCO.FnAfterRecedeApply = function (data) {
                return recedeApplyHandle();
            };
            TOPCO.FnsReady.push(function () {
                $('.rule').hide();
                var cocode = $('#hidCocode').val();
                if (cocode == 'T') {
                    $('#divRule_T').show();
                }
                else if (cocode == 'Z') {
                    $('#divRule_Z').show();
                }
                else {
                    $('#divRule').show();
                }
            });
        </script>
    </form>
</body>
</html>
