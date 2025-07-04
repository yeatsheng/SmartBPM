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
        var d1Table = "FRM004_D1";
        var srv = new FRM004Service(_dbSrv);
        var formData = GetFormData<Form004Data>();
        var bpStation = GetBPstation();
        uceFormHeader.FormName = PageLangs.Get("eform004_FormName", "請假單");

        if (formData.APP_EFORM_COMMON.Cocode.StartsWith("T") || formData.APP_EFORM_COMMON.Cocode.StartsWith("Z"))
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

        if (Request["tid"] != null)
        {
            hidBpStation.Value = bpStation;
        }

        hidEmpno.XDataBind = hidEmpno.GetBPMBindingString(masterTable);
        hidHrm_employee_id.XDataBind = hidHrm_employee_id.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        lblleave_type_name.XDataBind = lblleave_type_name.GetBPMBindingString(d1Table);
        hidbegin_date.XDataBind = hidbegin_date.GetBPMBindingString(d1Table);
        hidbegin_time.XDataBind = hidbegin_time.GetBPMBindingString(d1Table);
        hidend_date.XDataBind = hidend_date.GetBPMBindingString(d1Table);
        hidend_time.XDataBind = hidend_time.GetBPMBindingString(d1Table);
        lblhours.XDataBind = lblhours.GetBPMBindingString(d1Table);
        hidbegin_week.XDataBind = hidbegin_week.GetBPMBindingString(d1Table);
        hidend_week.XDataBind = hidend_week.GetBPMBindingString(d1Table);

        lblbegin_dateweektime.HiddenExpress = string.Format("javascript('BeginDateWeekTimeValue',{0},{1},{2})", hidbegin_date.XDataBind,hidbegin_week.XDataBind,hidbegin_time.XDataBind);
        lblend_dateweektime.HiddenExpress = string.Format("javascript('EndDateWeekTimeValue',{0},{1},{2})", hidend_date.XDataBind,hidend_week.XDataBind,hidend_time.XDataBind);

        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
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
    <script src="../../scripts/eForm/eform004.js?20250704001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="A"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <table class="table table-bordered">
                            <thead class="table-secondary">
                                <tr>
                                    <th colspan="6" class="TBborder bg-gray text-left"><%= PageLangs.Get("EForm004_", "累計請假時數") %></th>
                                </tr>
                                <tr>
                                    <th class="d-none"></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_", "假別") %></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_", "起始日期") %></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_", "截止日期") %></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_", "可休時數") %></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_", "剩餘時數") %></th>
                                    <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_", "已休時數") %><br />
                                        <%= PageLangs.Get("EForm004_", "(含申請中)") %></th>
                                </tr>
                            </thead>
                            <tbody id="empleaveinfo" style="border-top: none;">
                            </tbody>
                        </table>
                    </div>
                    <div class="mt-4">
                        <div id="divEmp" class="row TBborder d-none" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblEmpTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="ddlEmpno" DataValueField="code" DataTextField="cnName" runat="server" CssClass="w-15"></aspxform:XDropDownList>
                                <aspxform:XLabel ID="lblReplaceEmpTitle" runat="server" CssClass="font-red"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidEmpno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidEmpnamec" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidCorporationCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidCorporationName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidHrm_employee_id" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidAdm_rank" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidEmployTypeId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidGrade" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidJobCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidDepartmentCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidIsManagementFee" runat="server" HiddenInput="true"></aspxform:XTextBox>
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
                    </div>
                    <table id="tableD1" runat="server" class="table table-bordered mt-4" emptygrid="keepempty">
                        <thead class="table-secondary">
                            <tr>
                                <th class="d-none"></th>
                                <th class="TBborder bg-gray align-middle col-3"><%= PageLangs.Get("EForm004_", "假別") %></th>
                                <th class="TBborder bg-gray align-middle col-3"><%= PageLangs.Get("EForm004_", "開始日期") %></th>
                                <th class="TBborder bg-gray align-middle col-3"><%= PageLangs.Get("EForm004_", "結束日期") %></th>
                                <th class="TBborder bg-gray align-middle col-2"><%= PageLangs.Get("EForm004_", "請假時數") %></th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr id="rowD1" class="bg-white text-center">
                                <td class="Tb-middle TBborder" style="display: none">
                                    <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                </td>
                                <td class="align-middle TBborder col-3">
                                    <aspxform:XLabel ID="lblleave_type_name" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="align-middle TBborder col-3">
                                    <aspxform:XLabel ID="lblbegin_dateweektime" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidbegin_date" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="hidbegin_time" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="hidbegin_week" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </td>
                                <td class="align-middle TBborder col-3">
                                    <aspxform:XLabel ID="lblend_dateweektime" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidend_date" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="hidend_time" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="hidend_week" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </td>
                                <td class="align-middle TBborder col-2">
                                    <aspxform:XLabel ID="lblhours" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <div class="col-12">
                            <h2 class="SubTitle"><%=PageLangs.Get("eform004_Desc", "備註")%>：
                            </h2>
                            <p class="ListText font-red" id="T1" runat="server">
                                <span>1.</span>
                                <%=PageLangs.Get("eform004_ExpT1", "所有休假需事先申請，除『病假』或遇緊急狀況時，得於當日口頭告知主管，並在三個工作日內補請。")%>
                            </p>
                            <p class="ListText font-red" id="T2" runat="server">
                                <span>2.</span>
                                <%=PageLangs.Get("eform004_ExpT2", "未依規定請假者為[曠職]。")%>
                            </p>
                            <p class="ListText font-red" id="T3" runat="server">
                                <span>3.</span>
                                <%=PageLangs.Get("eform004_ExpT3", "年假以半日為最小計算單位，年假剩餘時數不足4小時者，得以剩餘時數一次請完。")%>
                            </p>
                            <p class="ListText font-red" id="Z3" runat="server">
                                <span>3.</span>
                                <%=PageLangs.Get("eform004_ExpZ3", "年假以半日為一申請單位。")%>
                            </p>
                            <p class="ListText font-red" id="T4" runat="server">
                                <span>4.</span>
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
                 <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
		};

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
		};
		
		TOPCO.FnsReady.push(function () {
            GetEmpLeaveInfo($('#hidHrm_employee_id input').val(), $('#hidEmpno input').val());
        });
		TOPCO.FnAfterPost = function (data) {
			//送件提交後事件              
        };
		TOPCO.FnAfterRecedeApply = function (data) {
			//退件給申請人事件  
		};	
		TOPCO.FnAfterRecedeOther = function (data) {
			//退件給非申請人事件
            };
            validateMsg = {                
            SunDay: '<%= PageLangs.Get("eform004_sunday","日") %>',
            MonDay: '<%= PageLangs.Get("eform004_monday","一") %>',
            TuesDay: '<%= PageLangs.Get("eform004_tuesday","二") %>',
            WednesDay: '<%= PageLangs.Get("eform004_wednesday","三") %>',
            ThursDay: '<%= PageLangs.Get("eform004_thursday","四") %>',
            FriDay: '<%= PageLangs.Get("eform004_friday","五") %>',
            SaturDay: '<%= PageLangs.Get("eform004_saturday","六") %>',            
        };
        </script>
    </form>
</body>
</html>
