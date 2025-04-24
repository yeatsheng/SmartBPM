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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM008";
        var srv = new FRM008Service(_dbSrv);
        var fixedCocode = LoginUser.CoCode.Length == 1 ? LoginUser.CoCode + "XX" : LoginUser.CoCode;

        hidCocode.Value = LoginUser.CoCode;
        hidCoName.Value = LoginUser.CoAbbv;
        hidEmpno.Value = LoginUser.UserID;
        hidEmpName.Value = LoginUser.UserName;
        hidOpenday.Value = srv.GetOpenDay(fixedCocode);

        uceFormHeader.FormName = PageLangs.Get("eform008_FormName", "出勤補登單");

        ccEmpList.XDataBindValue = ccEmpList.GetBPMBindingString(masterTable, colName: "empno");
        ccEmpList.XDataBindText = ccEmpList.GetBPMBindingString(masterTable, colName: "empnamec");

        ddlRegreason.XDataBind = ddlRegreason.GetBPMBindingString(masterTable, colName: "regreason");
        ddlOtherreasonno.XDataBind = ddlOtherreasonno.GetBPMBindingString(masterTable, colName: "otherreasonno");
        txtTempcardno.XDataBind = txtTempcardno.GetBPMBindingString(masterTable, colName: "tempcardno");
        chkIscrossday.XDataBind = chkIscrossday.GetBPMBindingString(masterTable, colName: "iscrossday");
        txtObject.XDataBind = txtObject.GetBPMBindingString(masterTable, colName: "object");
        txtReasonlist.XDataBind = txtReasonlist.GetBPMBindingString(masterTable, colName: "reasonlist");

        cpRegdates.XDataBind = cpRegdates.GetBPMBindingString(masterTable, colName: "regdates");
        cpRegdatee.XDataBind = cpRegdatee.GetBPMBindingString(masterTable, colName: "regdatee");

        ccAttester.XDataBindValue = ccAttester.GetBPMBindingString(masterTable, colName: "attesterno");
        ccAttester.XDataBindText = ccAttester.GetBPMBindingString(masterTable, colName: "attestername");

        ckbIncludeHigh.XDataBind = ckbIncludeHigh.GetBPMBindingString(masterTable);

        ddlRegreason.HiddenExpress = string.Format("javascript('regreasonChange',{0})", ddlRegreason.XDataBind);
        ddlOtherreasonno.HiddenExpress = string.Format("javascript('otherregreasonChange',{0})", ddlOtherreasonno.XDataBind);
        cpRegdates.HiddenExpress = string.Format("javascript('regdateChange',{0})", cpRegdates.XDataBind);
        ckbIncludeHigh.HiddenExpress = string.Format("javascript('includeHighChange',{0})", ckbIncludeHigh.XDataBind);

        chkIscrossday.Text = PageLangs.Get("eform008_Crossday_Title", "跨天班或休息日加班");
        ckbIncludeHigh.Text = PageLangs.Get("eform008_Include_High_Title", "包含高階主管");

        PageInit(srv);
    }
    private void PageInit(FRM008Service srv)
    {
        var formData = GetFormData<Form008Data>();
        var fixedCocode = LoginUser.CoCode.Length == 1 ? LoginUser.CoCode + "XX" : LoginUser.CoCode;

        //員工
        var emplist = srv.GetCoWorkList(LoginUser.CoCode, LoginUser.UserID, LoginUser.UserName);
        ccEmpList.DataSource = emplist;
        ccEmpList.DataBind();

        //補登原因
        var attendReasons = srv.GetAttendanceReasons(fixedCocode);
        ddlRegreason.DataSource = attendReasons;
        ddlRegreason.DataBind();
        foreach (ListItem item in ddlRegreason.Items)
        {
            if (item.Value.IndexOf("201") > -1)
            {
                ddlRegreason.SelectedIndex = ddlRegreason.Items.IndexOf(item);
                break;
            }
        }

        //臨時卡卡號補登原因
        ddlOtherreasonno.DataSource = new List<ListItem>
        {
            new ListItem{ Value = "1", Text = PageLangs.Get("eform008_Forget_Card", "忘帶卡") },
            new ListItem{ Value = "2", Text = PageLangs.Get("eform008_System_Abnormal", "系統異常") },
        };
        ddlOtherreasonno.DataBind();

        //補登類別時間
        //上班
        ddlWorktimes_Hour.Items.AddRange(srv.GetHours().ToArray());
        ddlWorktimes_Hour.Items.Insert(0, new ListItem { Value = "", Text = "" });
        ddlWorktimes_Min.Items.AddRange(srv.GetMinutes().ToArray());
        ddlWorktimes_Min.Items.Insert(0, new ListItem { Value = "", Text = "" });
        //休息開始
        ddlWorktimee_Hour.Items.AddRange(srv.GetHours().ToArray());
        ddlWorktimee_Hour.Items.Insert(0, new ListItem { Value = "", Text = "" });
        ddlWorktimee_Min.Items.AddRange(srv.GetMinutes().ToArray());
        ddlWorktimee_Min.Items.Insert(0, new ListItem { Value = "", Text = "" });
        //休息結束
        ddlResttimes_Hour.Items.AddRange(srv.GetHours().ToArray());
        ddlResttimes_Hour.Items.Insert(0, new ListItem { Value = "", Text = "" });
        ddlResttimes_Min.Items.AddRange(srv.GetMinutes().ToArray());
        ddlResttimes_Min.Items.Insert(0, new ListItem { Value = "", Text = "" });
        //下班
        ddlResttimee_Hour.Items.AddRange(srv.GetHours().ToArray());
        ddlResttimee_Hour.Items.Insert(0, new ListItem { Value = "", Text = "" });
        ddlResttimee_Min.Items.AddRange(srv.GetMinutes().ToArray());
        ddlResttimee_Min.Items.Insert(0, new ListItem { Value = "", Text = "" });

        //證明同仁
        var attesterList = srv.GetAttesterList(fixedCocode, "N");
        if (attesterList.Rows.Count > 0)
        {
            ccAttester.DataSource = attesterList;
            ccAttester.DataBind();
        }

        //專案資訊
        var projects = srv.GetEFProjects(LoginUser.UserID);
        if (projects.Rows.Count > 0)
        {
            ddlProjno.DataSource = projects;
            ddlProjno.DataBind();
            hidIsRequireProject.Value = "Y";
        }
        else
        {
            divProject.Visible = false;
        }
        ddlProjno.Items.Insert(0, new ListItem { Value = "", Text = PageLangs.Get("eform008_Select_Project", "請依需要選擇專案...") });

        //是否為幕僚人員
        hidIsStaff.Value = srv.CheckIsStaff(LoginUser.UserID) ? "Y" : "N";
        //是否為人事歸檔
        hidIsHRFinish.Value = new List<string> { "T", "Z" }.Contains(LoginUser.UserID.Substring(0, 1)) ? "Y" : "N";

        if (Request["did"] != null)//草稿
        {
            hidDraftId.Value = Request["did"].ToString();
        }

        if (Request["tid"] != null) //退件
        {
            hidTaskId.Value = Request["tid"].ToString();
        }


        if (Request["did"] != null || Request["tid"] != null)
        {
            if (!string.IsNullOrEmpty(formData.FRM008.worktimes))
            {
                ddlWorktimes_Hour.SelectedIndex = ddlWorktimes_Hour.Items.IndexOf(ddlWorktimes_Hour.Items.FindByValue(formData.FRM008.worktimes.Split(':')[0]));
                ddlWorktimes_Min.SelectedIndex = ddlWorktimes_Min.Items.IndexOf(ddlWorktimes_Min.Items.FindByValue(formData.FRM008.worktimes.Split(':')[1]));
            }
            if (!string.IsNullOrEmpty(formData.FRM008.worktimee))
            {
                ddlWorktimee_Hour.SelectedIndex = ddlWorktimee_Hour.Items.IndexOf(ddlWorktimee_Hour.Items.FindByValue(formData.FRM008.worktimee.Split(':')[0]));
                ddlWorktimee_Min.SelectedIndex = ddlWorktimee_Min.Items.IndexOf(ddlWorktimee_Min.Items.FindByValue(formData.FRM008.worktimee.Split(':')[1]));
            }
            if (!string.IsNullOrEmpty(formData.FRM008.resttimes))
            {
                ddlResttimes_Hour.SelectedIndex = ddlResttimes_Hour.Items.IndexOf(ddlResttimes_Hour.Items.FindByValue(formData.FRM008.resttimes.Split(':')[0]));
                ddlResttimes_Min.SelectedIndex = ddlResttimes_Min.Items.IndexOf(ddlResttimes_Min.Items.FindByValue(formData.FRM008.resttimes.Split(':')[1]));
            }
            if (!string.IsNullOrEmpty(formData.FRM008.resttimee))
            {
                ddlResttimee_Hour.SelectedIndex = ddlResttimee_Hour.Items.IndexOf(ddlResttimee_Hour.Items.FindByValue(formData.FRM008.resttimee.Split(':')[0]));
                ddlResttimee_Min.SelectedIndex = ddlResttimee_Min.Items.IndexOf(ddlResttimee_Min.Items.FindByValue(formData.FRM008.resttimee.Split(':')[1]));
            }
            if (!string.IsNullOrEmpty(formData.FRM008.tempcardno))
            {
                txtTempcardno.Text = formData.FRM008.tempcardno;
            }
        }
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
    <script src="../../scripts/eForm/eform008.js?20250423014"></script>
    <style type="text/css">
        .rule {
            display: none;
            margin-top: 1rem;
            color: red;
        }

        .notFilled {
            color: red;
        }

        .disabled {
            background-color: rgb(233, 236, 239);
        }

        .TableText{
            margin: 0.5rem;
        }

        .regtime-input{
            margin-bottom: 0.1rem;
            margin-right: 2rem;
        }
        .regtime-label{
            margin-left: 0.3rem;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="false"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="A" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <div class="mt-4"></div>
                    <div class="row TBborder divEmpList">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span id="empnoTitle"><%=PageLangs.Get("eform008_Empno", "員工")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <cc1:AutoComplete ID="ccEmpList" TextField="empname" ValueField="empno" runat="server" SearchField="empno,empname" class="yz-xform-field-wrap" OnClientSelectedValueChanged="emplistChange">
                                <Columns>
                                    <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px"
                                        Title="工號" />
                                    <cc1:AutoCompleteColumn BaseFieldName="empname" HorizontalAlign="Center" Width="120px"
                                        Title="中文姓名" />
                                </Columns>
                            </cc1:AutoComplete>
                            <div id="divIsAgent">
                                <p class="TableText font-red" style="margin-top: 0.5rem">【<%=PageLangs.Get("eform008_Agent_Title", "代填")%>】</p>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span id="regreasonTitle"><%=PageLangs.Get("eform008_RegReason", "補登原因")%></span>
                        </div>
                        <div class="col-4 ContentB">
                            <div class="col-4 ContentB">
                                <aspxform:XDropDownList CssClass="w-100" Width="50px" ID="ddlRegreason" runat="server" DataTextField="regreasonname" DataValueField="regreason"></aspxform:XDropDownList>
                            </div>
                            <div class="col-8 ContentB divIsDelayed">
                                <p class="TableText font-red" style="margin-top: 5px"><%=PageLangs.Get("eform008_Delayed_Remark", "【逾期補登】(需簽核至總經理層級)")%></p>
                            </div>
                        </div>
                        <div class="col-2 Title bg-gray divTempcard">
                            <span class="font-red">*</span>
                            <span id="tempcardTitle"><%=PageLangs.Get("eform008_TempCard", "臨時卡卡號")%></span>
                        </div>
                        <div class="col-4 ContentB divTempcard">
                            <aspxform:XDropDownList CssClass="w-100" ID="ddlOtherreasonno" runat="server" DataTextField="Text" DataValueField="Value"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="txtTempcardno" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span id="regdateTitle"><%=PageLangs.Get("eform008_RegDate", "補登日期")%></span>
                        </div>
                        <div class="col-10 ContentB BrText">
                            <div class="col-12 tr-box">
                                <aspxform:XDateTimePicker ID="cpRegdates" runat="server" BorderColor="#DCDCDC" BorderWidth="1" onchange="regdateChange();" />
                                <div class="symbol divRegdatee" style="margin: 0 1rem;"><%=PageLangs.Get("eform008_To", "至")%></div>
                                <aspxform:XDateTimePicker ID="cpRegdatee" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <div class="tr-box" style="margin: 0.5rem 1rem;">
                                    <aspxform:XCheckBox ID="chkIscrossday" runat="server" />
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span id="regtimeTitle"><%=PageLangs.Get("eform008_RegTime", "補登類別時間")%></span>
                        </div>
                        <div class="col-10 ContentB BrText">
                            <div class="col-12 row">
                                <div class="col-3 row">
                                    <div class="col-4 Title" id="worktimesTitle">
                                        <input class="form-check-input regtime-input" type="checkbox" id="ckbWorktimes" onchange="regtimeChecked(this)" />
                                        <label class="regtime-label" for="ckbWorktimes"><%=PageLangs.Get("eform008_Worktimes", "上班")%></label>
                                    </div>
                                    <div class="col-8 ContentB">
                                        <aspxform:XDropDownList CssClass="w-100" ID="ddlWorktimes_Hour" runat="server"></aspxform:XDropDownList>
                                        <div class="symbol">：</div>
                                        <aspxform:XDropDownList CssClass="w-100" ID="ddlWorktimes_Min" runat="server"></aspxform:XDropDownList>
                                    </div>
                                </div>
                                <div class="col-3 row divSales">
                                    <div class="col-4 Title" id="resttimesTitle">
                                        <input class="form-check-input regtime-input" type="checkbox" id="ckbResttimes" onchange="regtimeChecked(this)" />
                                        <label class="regtime-label" for="ckbResttimes"><%=PageLangs.Get("eform008_Resttimes", "休息開始")%></label>
                                    </div>
                                    <div class="col-8 ContentB">
                                        <aspxform:XDropDownList CssClass="w-100" ID="ddlResttimes_Hour" runat="server"></aspxform:XDropDownList>
                                        <div class="symbol">：</div>
                                        <aspxform:XDropDownList CssClass="w-100" ID="ddlResttimes_Min" runat="server"></aspxform:XDropDownList>
                                    </div>
                                </div>
                                <div class="col-3 row divSales">
                                    <div class="col-4 Title" id="resttimeeTitle">
                                        <input class="form-check-input regtime-input" type="checkbox" id="ckbResttimee" onchange="regtimeChecked(this)" />
                                        <label class="regtime-label" for="ckbResttimee"><%=PageLangs.Get("eform008_Resttimee", "休息結束")%></label>
                                    </div>
                                    <div class="col-8 ContentB">
                                        <aspxform:XDropDownList CssClass="w-100" ID="ddlResttimee_Hour" runat="server"></aspxform:XDropDownList>
                                        <div class="symbol">：</div>
                                        <aspxform:XDropDownList CssClass="w-100" ID="ddlResttimee_Min" runat="server"></aspxform:XDropDownList>
                                    </div>
                                </div>
                                <div class="col-3 row">
                                    <div class="col-4 Title" id="worktimeeTitle">
                                        <input class="form-check-input regtime-input" type="checkbox" id="ckbWorktimee" onchange="regtimeChecked(this)" />
                                        <label class="regtime-label" for="ckbWorktimee"><%=PageLangs.Get("eform008_Worktimee", "下班")%></label>
                                    </div>
                                    <div class="col-8 ContentB">
                                        <aspxform:XDropDownList CssClass="w-100" ID="ddlWorktimee_Hour" runat="server"></aspxform:XDropDownList>
                                        <div class="symbol">：</div>
                                        <aspxform:XDropDownList CssClass="w-100" ID="ddlWorktimee_Min" runat="server"></aspxform:XDropDownList>
                                    </div>
                                </div>
                            </div>
                            <div class="col-12">
                                <p class="TableText font-red"><%=PageLangs.Get("eform008_regtime_remind", "請依需求勾選補登類別")%></p>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder divObject">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span id="objectTitle"><%=PageLangs.Get("eform008_Object", "公務洽辦對象")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtObject" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span id="reasonlistTitle"><%=PageLangs.Get("eform008_Reasonlist", "原因說明")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtReasonlist" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="3"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder divAttester">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span id="attesterTitle"><%=PageLangs.Get("eform008_Attester", "證明同仁")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <cc1:AutoComplete ID="ccAttester" TextField="cnname" ValueField="code" runat="server" SearchField="code,cnname,name" class="yz-xform-field-wrap">
                                <Columns>
                                    <cc1:AutoCompleteColumn BaseFieldName="name" HorizontalAlign="Center" Width="100px"
                                        Title="部門" />
                                    <cc1:AutoCompleteColumn BaseFieldName="code" HorizontalAlign="Center" Width="100px"
                                        Title="工號" />
                                    <cc1:AutoCompleteColumn BaseFieldName="cnname" HorizontalAlign="Center" Width="120px"
                                        Title="中文姓名" />
                                </Columns>
                            </cc1:AutoComplete>
                            <div class="tr-box" style="margin: 0.5rem 1rem;">
                                <aspxform:XCheckBox ID="ckbIncludeHigh" runat="server" />
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder" runat="server" id="divProject">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span id="projectTitle"><%=PageLangs.Get("eform008_ProjectInfo", "專案資訊")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDropDownList CssClass="w-100" ID="ddlProjno" runat="server" DataTextField="PROJNAME" DataValueField="PROJNO"></aspxform:XDropDownList>
                        </div>
                    </div>
                    <div class="rule" id="divRule_T">
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_T_1", "1. 因公務未刷上班牌者，需於前一日填寫。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_T_2", "2. 若補登原因為（忘打卡），請申請人按『送件』，即會出現指定人員之選項，可由此選定證明同仁。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_T_3", "3. 忘打卡者無論發生幾次都要補登，不影響考勤之忘打卡次數每月以兩次為限，自第三次起，扣事假二小時，第四次，扣事假二小時，共計四小時，依次類推。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_T_4", "4. 出勤補登單超過5個工作日（從發生之日起）還未發出者，視為曠職。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_T_5", "5. \"逾期補登\"簽核主管需簽至總經理層級。")%></p>
                    </div>
                    <div class="rule" id="divRule_Z">
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_Z_1", "1. 因公務未刷上班卡者，除特殊情形：外須於前一日填寫。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_Z_2", "2. 因公務未刷下班卡者，除特殊情形：外須於翌日內填寫，逾期視同忘打卡。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_Z_3", "3. 忘打卡者無論發生幾次都要補登，不影響考勤之忘打卡次數每月以兩次為限，自第三次起，每次記遲到或早退一次，並扣事假一小時。")%></p>
                        <p class="ListText font-red"><%=PageLangs.Get("eform008_Rule_Z_4", "4. 出勤補登單超過5個工作日（從發生之日起）還未發出者，視為曠職。")%></p>
                    </div>
                    <div class="rule" id="divRule">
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
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false" />
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidTaskId" runat="server">
                <input type="hidden" id="hidDraftId" runat="server">
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidCocode" runat="server">
                <input type="hidden" id="hidCoName" runat="server">
                <input type="hidden" id="hidEmpno" runat="server">
                <input type="hidden" id="hidEmpName" runat="server">
                <input type="hidden" id="hidOpenday" runat="server">
                <input type="hidden" id="hidDelayed" runat="server">
                <input type="hidden" id="hidIsSales" runat="server">
                <input type="hidden" id="hidIsStaff" runat="server">
                <input type="hidden" id="hidIsHRFinish" runat="server">
                <input type="hidden" id="hidIsRequireProject" runat="server">
                <input type="hidden" id="hidReminderRegCount" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
    <script type="text/javascript">
        TOPCO.FnBeforeDraft = function (data) {
            return tempDoTransaction(data);
        }
        TOPCO.FnBeforeSubmit = function (data) {
            return applyDoTransaction(data);
        }
        TOPCO.FnAfterPost = function (data) {
            if (data.success === false) return false;
            return afterPostDoTransaction(TOPCO.tempData, data);
        };
        TOPCO.FnsReady.push(function () {
            $('.rule').hide();
            $('.divEmpList').hide();
            $('#divIsAgent').hide();

            var cocode = $('#hidCocode').val();

            var empno = $('#hidEmpno').val();
            var empname = $('#hidEmpName').val();
            if ($('#hidDraftId').val() == '' && $('#hidTaskId').val() == '') {
                $("#ccEmpList_xtxt_Value input").val(empno);
                $("#ccEmpList_xtxt_Text input").val(empname);
            }
            else {
                var emp = $("#ccEmpList_xtxt_Value input").val();
                if (emp != empno) {
                    $('#divIsAgent').show();
                }
            }

            if (cocode == 'J07' || cocode == 'J10' || cocode == 'J17') {
                $('.divEmpList').show();
            }

            const timeTypes = {
                'Worktimes': '#ddlWorktimes',
                'Resttimes': '#ddlResttimes',
                'Resttimee': '#ddlResttimes',
                'Worktimee': '#ddlWorktimee'
            };

            // 遍歷所有時間類型進行停用
            for (const [_, selector] of Object.entries(timeTypes)) {
                const $hourSelect = $(`${selector}_Hour select`);
                const $minSelect = $(`${selector}_Min select`);
                const $hourDiv = $(`${selector}_Hour`);
                const $minDiv = $(`${selector}_Min`);

                // 停用時間選擇
                $hourSelect.prop('disabled', true);
                $minSelect.prop('disabled', true);
                $hourDiv.addClass('disabled');
                $minDiv.addClass('disabled');
                $hourSelect.val('');
                $minSelect.val('');
            }

            if (cocode == 'T') {
                $('#divRule_T').show();
            }
            else if (cocode == 'Z') {
                $('#divRule_Z').show();
            }
            else {
                $('#divRule').show();
            }




            TOPCO.lockRejectForm(); //退件後會將所有欄位(BPM控件)設定為唯讀
        });
        Common = {
            FormTitle: '<%= PageLangs.Get("eform008_FormName", "出勤補登單") %>',
            Delayed: '<%= PageLangs.Get("eform008_DelayedTitle", "逾期補登") %>',
            TempCard: '<%=PageLangs.Get("eform008_TempCard", "臨時卡卡號")%>',
            SystemError: '<%=PageLangs.Get("eform008_SystemError", "系統異常")%>',
        };
        validateMsg = {
            delayWarning: '<%= PageLangs.Get("eform008_waring_delay", "提醒您，出勤補登日期須於出勤異常當日起{0}個工作日內登錄, 逾期補登將簽核至總經理，請確認！")%>',
            regRemind: '<%= PageLangs.Get("eform008_waring_thismonth", "提醒：以後請注意補登時間請於[當月份]底完成補登,以免影響出缺勤補登權益")%>',
            regdateStarEnd: '<%= PageLangs.Get("eform008_validate_regdate", "補登日期的開始日期需小於結束日期")%>',
            regdateOverdue: '<%= PageLangs.Get("eform008_validate_regdate_overdue", "補登日期已逾補登期限！補登起訖日期應於表單發起日往前一個月的月初至往後一個月的月底期限內。")%>',
            regdateDuplicate: '<%= PageLangs.Get("eform008_validate_regdate_same", "您已申請過此期間的出勤補登，單號: {0}")%>',
            applydateOverdue: '<%= PageLangs.Get("eform008_validate_applydate", "表單申請日期已超過期限，無法進行補登！逾期補登-應於需補登日期次月15日前完成申請。")%>',
            worktimesIncomplete: '<%= PageLangs.Get("eform008_validate_worktimes_incomplete", "上班的時間不完整,請確認!")%>',
            worktimeeIncomplete: '<%= PageLangs.Get("eform008_validate_worktimee_incomplete", "下班的時間不完整,請確認!")%>',
            resttimesIncomplete: '<%= PageLangs.Get("eform008_validate_resttimes_incomplete", "休息開始的時間不完整,請確認!")%>',
            resttimeeIncomplete: '<%= PageLangs.Get("eform008_validate_resttimee_incomplete", "休息結束的時間不完整,請確認!")%>',
            worktimeStartEnd: '<%= PageLangs.Get("eform008_validate_worktime", "補登上下班時間 上班時間需小於下班時間")%>',
            resttimeStartEnd: '<%= PageLangs.Get("eform008_validate_resttime", "補登休息時間 休息開始時間需小於休息結束時間")%>',
            holidayRegOnlyOne: '<%= PageLangs.Get("eform008_validate_holiday_only_one", "休息日的休息卡只能選擇一天進行補登，無法同時補登兩天以上的休息卡")%>',
            applyEqualAttester: '<%= PageLangs.Get("eform008_validate_attester_same", "證明同仁不能為自己。")%>',
            attachFiles: '<%= PageLangs.Get("eform008_validate_attach", "請於原因說明詳述異常狀況並檢附異常畫面")%>',
            monthClosed: '<%= PageLangs.Get("eform008_validate_month_closed", "考勤期間已關帳, 不可送審!")%>',
            regCountCheck_T: '<%= PageLangs.Get("eform008_validate_regcount_T", "上班忘打卡每月以兩次為限，自第三次起，扣事假二小時，第四次，扣事假二小時共計四小時，依次類推")%>',
            regCountCheck_Z: '<%= PageLangs.Get("eform008_validate_regcount_Z", "上班忘打卡每月以兩次為限，自第三次起，扣事假一小時，依次類推")%>',
            regCountCheck: '<%= PageLangs.Get("eform008_validate_regcount", "您已超過該每月出勤補登單忘打卡次數限制(2次)，故無法發起該表單!")%>',
            regCountCheck_Year: '<%= PageLangs.Get("eform008_validate_regcount_year", "您已超過該年度出勤補登單忘打卡次數，故無法發起該表單!")%>',
            empnoEmpty: '<%= PageLangs.Get("eform008_validate_empno_empty", "員工為必填！")%>',
            regreasonEmpty: '<%= PageLangs.Get("eform008_validate_regreason_empty", "補登原因為必填！")%>',
            regdateEmpty: '<%= PageLangs.Get("eform008_validate_regdate_empty", "補登日期為必填！")%>',
            regtimeEmpty: '<%= PageLangs.Get("eform008_validate_regtime_empty", "請至少選一種補登類別時間")%>',
            reasonListEmpty: '<%= PageLangs.Get("eform008_validate_reasonlist_empty", "原因說明為必填！")%>',
            objectEmpty: '<%= PageLangs.Get("eform008_validate_object_empty", "公務洽辦對象為必填！")%>',
            attesterEmpty: '<%= PageLangs.Get("eform008_validate_attester_empty", "證明同仁為必填！")%>',
            tempcardEmpty: '<%= PageLangs.Get("eform008_validate_tempcard_empty", "臨時卡卡號為必填！")%>',
            projectEmpty: '<%= PageLangs.Get("eform008_validate_project_empty", "專案資訊為必填！")%>',
            corpNotMatched: '<%= PageLangs.Get("eform008_validate_corpNotMatched", "您所屬公司別{0}與表單公司{1}不符, 請切換公司！")%>',
        };
    </script>
</body>
</html>
