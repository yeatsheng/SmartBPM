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
        hidEmpno.Value = LoginUser.UserID;
        hidEmpName.Value = LoginUser.UserName;
        hidOpenday.Value = srv.GetOpenDay(fixedCocode);

        uceFormHeader.FormName = PageLangs.Get("eform008_FormName", "出勤補登單");

        ccEmpList.XDataBindValue = ccEmpList.GetBPMBindingString(masterTable, colName: "empno");
        ccEmpList.XDataBindText = ccEmpList.GetBPMBindingString(masterTable, colName: "empnamec");

        ddlRegreason.XDataBind = ddlRegreason.GetBPMBindingString(masterTable, colName: "regreason");
        hidDelayed.XDataBind = hidDelayed.GetBPMBindingString(masterTable, colName: "isdelayed");
        chkIscrossday.XDataBind = chkIscrossday.GetBPMBindingString(masterTable, colName: "iscrossday");
        txtObject.XDataBind = txtObject.GetBPMBindingString(masterTable, colName: "object");
        txtReasonlist.XDataBind = txtReasonlist.GetBPMBindingString(masterTable, colName: "reasonlist");

        cpRegdates.XDataBind = cpRegdates.GetBPMBindingString(masterTable, colName: "regdates");
        cpRegdatee.XDataBind = cpRegdatee.GetBPMBindingString(masterTable, colName: "regdatee");
        hidWorktimes.XDataBind = hidWorktimes.GetBPMBindingString(masterTable, colName: "worktimes");
        hidWorktimee.XDataBind = hidWorktimee.GetBPMBindingString(masterTable, colName: "worktimee");
        hidResttimes.XDataBind = hidResttimes.GetBPMBindingString(masterTable, colName: "resttimes");
        hidResttimee.XDataBind = hidResttimee.GetBPMBindingString(masterTable, colName: "resttimee");
        hidSM.XDataBind = hidSM.GetBPMBindingString(masterTable, colName: "smempno");
        hidSMName.XDataBind = hidSMName.GetBPMBindingString(masterTable, colName: "smempname");
        hidPM.XDataBind = hidPM.GetBPMBindingString(masterTable, colName: "pmempno");
        hidPMName.XDataBind = hidPMName.GetBPMBindingString(masterTable, colName: "pmempname");

        ccAttester.XDataBindValue = ccAttester.GetBPMBindingString(masterTable, colName: "attesterno");
        ccAttester.XDataBindText = ccAttester.GetBPMBindingString(masterTable, colName: "attestername");

        ckbIncludeHigh.XDataBind = ckbIncludeHigh.GetBPMBindingString(masterTable);

        ddlRegreason.HiddenExpress = string.Format("javascript('regreasonChange',{0})", ddlRegreason.XDataBind);
        cpRegdates.HiddenExpress = string.Format("javascript('regdateChange',{0})", cpRegdates.XDataBind);
        ckbIncludeHigh.HiddenExpress = string.Format("javascript('includeHighChange',{0})", ckbIncludeHigh.XDataBind);

        chkIscrossday.Text = PageLangs.Get("EForm008_", "跨天班或休息日加班");
        ckbIncludeHigh.Text = PageLangs.Get("EForm008_", "包含高階主管");

        PageInit(srv);

    }
    private void PageInit(FRM008Service srv)
    {
        HRMWebService hrmSrv = new HRMWebService();
        var fixedCocode = LoginUser.CoCode.Length == 1 ? LoginUser.CoCode + "XX" : LoginUser.CoCode;

        //員工
        var emplist = srv.GetCoWorkList(LoginUser.UserID);
        ccEmpList.DataSource = emplist;
        ccEmpList.DataBind();

        //補登原因
        var attendReasons = hrmSrv.GetAttendanceReasons(fixedCocode);
        ddlRegreason.DataSource = attendReasons;
        ddlRegreason.DataBind();

        //臨時卡卡號補登原因
        ddlOtherreasonno.DataSource = new List<ListItem>
        {
            new ListItem{ Value = "1", Text = PageLangs.Get("eform008_", "忘刷卡") },
            new ListItem{ Value = "2", Text = PageLangs.Get("eform008_", "系統異常") },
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

        ////證明同仁
        //var attesterList = srv.GetAttesterList(fixedCocode, "N");
        //ccAttester.DataSource = attesterList;
        //ccAttester.DataBind();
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
    <script src="../../scripts/eForm/eform008.js?20250306002"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="false"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <div class="mt-4"></div>
                    <div class="row TBborder divEmpList">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm008_", "員工")%>
                        </div>
                        <div class="col-10 ContentB">
                            <cc1:AutoComplete ID="ccEmpList" TextField="empname" ValueField="empno" runat="server" SearchField="empno,empname" class="yz-xform-field-wrap">
                                <Columns>
                                    <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px"
                                        Title="工號" />
                                    <cc1:AutoCompleteColumn BaseFieldName="empname" HorizontalAlign="Center" Width="120px"
                                        Title="中文姓名" />
                                </Columns>
                            </cc1:AutoComplete>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm008_", "補登原因")%>
                        </div>
                        <div class="col-4 ContentB">
                            <div class="col-4 ContentB">
                                <aspxform:XDropDownList CssClass="w-100" Width="50px" ID="ddlRegreason" runat="server" DataTextField="regreasonname" DataValueField="regreason"></aspxform:XDropDownList>
                            </div>
                            <div class="col-8 ContentB divIsDelayed">
                                <p class="TableText font-red" style="margin-top: 5px"><%=PageLangs.Get("EForm008_", "【逾期補登】(需簽核至總經理層級)")%></p>
                                <aspxform:XTextBox ID="hidDelayed" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="col-2 Title bg-gray divTempcard">
                            <%=PageLangs.Get("EForm008_", "臨時卡卡號")%>
                        </div>
                        <div class="col-4 ContentB divTempcard">
                            <aspxform:XDropDownList CssClass="w-100" ID="ddlOtherreasonno" runat="server"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="txtTempcardno" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm008_", "補登日期")%>
                        </div>
                        <div class="col-10 ContentB BrText">
                            <div class="col-12 tr-box">
                                <aspxform:XDateTimePicker ID="cpRegdates" runat="server" BorderColor="#DCDCDC" BorderWidth="1" onchange="regdateChange();" />
                                <div class="symbol divRegdatee"><%=PageLangs.Get("EForm008_", "至")%></div>
                                <aspxform:XDateTimePicker ID="cpRegdatee" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <div class="tr-box">
                                    <aspxform:XCheckBox ID="chkIscrossday" runat="server" />
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm008_", "補登類別時間")%>
                        </div>
                        <div class="col-10 ContentB">
                            <div class="col-3 row">
                                <div class="col-4 Title">上班</div>
                                <div class="col-8 ContentB">
                                    <aspxform:XDropDownList CssClass="w-100" ID="ddlWorktimes_Hour" runat="server"></aspxform:XDropDownList>
                                    <div class="symbol">：</div>
                                    <aspxform:XDropDownList CssClass="w-100" ID="ddlWorktimes_Min" runat="server"></aspxform:XDropDownList>
                                    <aspxform:XTextBox ID="hidWorktimes" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                            </div>
                            <div class="col-3 row divSales">
                                <div class="col-4 Title">休息開始</div>
                                <div class="col-8 ContentB">
                                    <aspxform:XDropDownList CssClass="w-100" ID="ddlResttimes_Hour" runat="server"></aspxform:XDropDownList>
                                    <div class="symbol">：</div>
                                    <aspxform:XDropDownList CssClass="w-100" ID="ddlResttimes_Min" runat="server"></aspxform:XDropDownList>
                                    <aspxform:XTextBox ID="hidResttimes" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                            </div>
                            <div class="col-3 row divSales">
                                <div class="col-4 Title">休息結束</div>
                                <div class="col-8 ContentB">
                                    <aspxform:XDropDownList CssClass="w-100" ID="ddlResttimee_Hour" runat="server"></aspxform:XDropDownList>
                                    <div class="symbol">：</div>
                                    <aspxform:XDropDownList CssClass="w-100" ID="ddlResttimee_Min" runat="server"></aspxform:XDropDownList>
                                    <aspxform:XTextBox ID="hidResttimee" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                            </div>
                            <div class="col-3 row">
                                <div class="col-4 Title">下班</div>
                                <div class="col-8 ContentB">
                                    <aspxform:XDropDownList CssClass="w-100" ID="ddlWorktimee_Hour" runat="server"></aspxform:XDropDownList>
                                    <div class="symbol">：</div>
                                    <aspxform:XDropDownList CssClass="w-100" ID="ddlWorktimee_Min" runat="server"></aspxform:XDropDownList>
                                    <aspxform:XTextBox ID="hidWorktimee" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder divObject">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm008_", "公務洽辦對象")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtObject" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm008_", "原因說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtReasonlist" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder divAttester">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm008_", "證明同仁")%>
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
                            <div class="tr-box">
                                <aspxform:XCheckBox ID="ckbIncludeHigh" runat="server" />
                                <aspxform:XTextBox ID="hidIncludeHigh" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm008_", "專案資訊")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDropDownList CssClass="w-100" ID="txtProjno" runat="server" DataTextField="Name" DataValueField="Code"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidSM" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidSMName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidPM" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidPMName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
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
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidCocode" runat="server">
                <input type="hidden" id="hidEmpno" runat="server">
                <input type="hidden" id="hidEmpName" runat="server">
                <input type="hidden" id="hidOpenday" runat="server">
                <input type="hidden" id="hidIsSales" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
    <script type="text/javascript">
        TOPCO.FnBeforeDraft = function (data) {
            return applyDoTransaction(data);
        }

        TOPCO.FnBeforeSubmit = function (data) {
            return applyDoTransaction(data);
        }

        TOPCO.FnsReady.push(function () {

            $('.divEmpList').hide();

            var cocode = $('#hidCocode').val();
            var empno = $('#hidEmpno').val();
            var empname = $('#hidEmpName').val();;
            $("#ccEmpList_xtxt_Value input").val(empno);
            $("#ccEmpList_xtxt_Text input").val(empname);

            if (cocode == 'J07' || cocode == 'J10' || cocode == 'J17') {
                $('.divEmpList').show();
            }

        });
        validateMsg = {
            txtTopicValue: '<%= PageLangs.Get("eform008_validate_txtTopic","請填寫主旨") %>',
            txtDescContentValue: '<%= PageLangs.Get("eform008_validate_txtDescContent","請填寫意見") %>',
            CosignUserValue: '<%= PageLangs.Get("eform008_validate_CosignUser","請填寫會簽人員") %>',
        };
    </script>
</body>
</html>
