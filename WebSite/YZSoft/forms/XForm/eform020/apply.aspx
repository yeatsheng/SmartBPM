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
        var masterTable = "FRM020";
        var d1Table = "FRM020_D1";
        var srv = new FRM020Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform020_FormName", "差異分析表");
        hidFormName.Value = PageLangs.Get("eform005_FormName", "差異分析表");
        lblDeptTitle.Text = PageLangs.Get("EForm020_Dept", "業績部門");
        lblChargeEmpTitle.Text = PageLangs.Get("EForm020_ChargeEmp", "負責人員");
        lblTopicTitle.Text = PageLangs.Get("EForm020_Topic", "主旨");
        //業績年月
        ddlAchievementDateByYYYY.XDataBind = ddlAchievementDateByYYYY.GetBPMBindingString(masterTable);
        hidYYYY.XDataBind = hidYYYY.GetBPMBindingString(masterTable);
        hidYYYY.HiddenExpress = string.Format("javascript('YYYYValueChange',{0})", ddlAchievementDateByYYYY.XDataBind);

        ddlAchievementDateByMM.XDataBind = ddlAchievementDateByMM.GetBPMBindingString(masterTable);
        hidMM.XDataBind = hidMM.GetBPMBindingString(masterTable);
        hidMM.HiddenExpress = string.Format("javascript('MMValueChange',{0})", ddlAchievementDateByMM.XDataBind);
        hidAchievementDate.XDataBind = hidAchievementDate.GetBPMBindingString(masterTable);
        //業績年月 End

        //業務部門
        atcDept.XDataBindText = atcDept.GetBPMBindingString(tableName: masterTable, colName: "deptabbv");
        atcDept.XDataBindValue = atcDept.GetBPMBindingString(tableName: masterTable, colName: "deptno");

        hidGroupDeptNo.XDataBind = hidGroupDeptNo.GetBPMBindingString(masterTable);
        hidGroupDeptName.XDataBind = hidGroupDeptName.GetBPMBindingString(masterTable);
        hidLeader.XDataBind = hidLeader.GetBPMBindingString(masterTable);
        hidLeaderName.XDataBind = hidLeaderName.GetBPMBindingString(masterTable);

        //負責人員
        atcChargeEmp.XDataBindText = atcChargeEmp.GetBPMBindingString(tableName: masterTable, colName: "empnamec");
        atcChargeEmp.XDataBindValue = atcChargeEmp.GetBPMBindingString(tableName: masterTable, colName: "empno");

        hidChargeEmp.XDataBind = hidChargeEmp.GetBPMBindingString(masterTable);
        hidChargeEmpName.XDataBind = hidChargeEmpName.GetBPMBindingString(masterTable);
        //負責人員
        txtTopic.XDataBind = txtTopic.GetBPMBindingString(masterTable);//主旨

        //明細表
        tableD1.SetGridAttr(d1Table);
        lblacct_attr_name.XDataBind = lblacct_attr_name.GetBPMBindingString(d1Table);

        hidActual_Amt.XDataBind = hidActual_Amt.GetBPMBindingString(d1Table);
        lblActual_Amt.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidActual_Amt.XDataBind);

        hidBG_Amt.XDataBind = hidBG_Amt.GetBPMBindingString(d1Table);
        lblBG_Amt.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidBG_Amt.XDataBind);

        hidDiff_Amt.XDataBind = hidDiff_Amt.GetBPMBindingString(d1Table);
        lblDiff_Amt.HiddenExpress = string.Format("javascript('GetFormatNumber',{0})", hidDiff_Amt.XDataBind);

        hidDiff_Rate.XDataBind = hidDiff_Rate.GetBPMBindingString(d1Table);
        lblDiff_Rate.HiddenExpress = string.Format("javascript('GetFormatPer',{0})", hidDiff_Rate.XDataBind);

        hidAch_Rate.XDataBind = hidAch_Rate.GetBPMBindingString(d1Table);
        lblAch_Rate.HiddenExpress = string.Format("javascript('GetFormatPer',{0})", hidAch_Rate.XDataBind);

        txtDifferenceDesc.XDataBind = txtDifferenceDesc.GetBPMBindingString(d1Table);

        hidYM.XDataBind = hidYM.GetBPMBindingString(d1Table);
        hidDeptNo.XDataBind = hidDeptNo.GetBPMBindingString(d1Table);
        hidDeptName.XDataBind = hidDeptName.GetBPMBindingString(d1Table);
        hidBI_RPT_ID.XDataBind = hidBI_RPT_ID.GetBPMBindingString(d1Table);
        hidAcct_attr_id.XDataBind = hidAcct_attr_id.GetBPMBindingString(d1Table);
        //明細表End

        //是否有重大差異表
        chkImportantDiff.XDataBind = chkImportantDiff.GetBPMBindingString(masterTable);
        hidIsImportantDiff.XDataBind = hidIsImportantDiff.GetBPMBindingString(masterTable);
        hidIsImportantDiff.HiddenExpress = string.Format("javascript('IsImportantDiffValueChange',{0})", chkImportantDiff.XDataBind);
        //是否有重大差異表

        txtTrackingLastItem.XDataBind = txtTrackingLastItem.GetBPMBindingString(masterTable);//上期追蹤事項
        txtTrackingItem.XDataBind = txtTrackingItem.GetBPMBindingString(masterTable);//本期追蹤事項
        txtImprovementContent.XDataBind = txtImprovementContent.GetBPMBindingString(masterTable);//因應對策及預計改善進度

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }

        Bind(srv);//資料綁定autoComplete
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM020Service srv)
    {
        atcDept.DataSource = srv.GetDeptData(LoginUser.CoCode);
        atcDept.DataBind();
        atcChargeEmp.DataSource = srv.GetChargeEmp(LoginUser.CoCode, LoginUser.UserID);
        atcChargeEmp.DataBind();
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
    <script src="../../scripts/eForm/Numeral.js"></script>
    <script src="../../scripts/eForm/eform020.js?20230608003"></script>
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
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm020_AchievementDate", "業績年月")%>
                            </div>
                            <div class="col-10 ContentB">
                                <div class="col-2">
                                    <aspxform:XDropDownList ID="ddlAchievementDateByYYYY" runat="server" Width="100px"></aspxform:XDropDownList>
                                    <aspxform:XTextBox ID="hidYYYY" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                                <span class="col-1 d-flex align-items-center pl-0 pr-0"><%=PageLangs.Get("Eorm020_AchievementDateByYYYY", "年份")%></span>

                                <div class="col-2 pl-0">
                                    <aspxform:XDropDownList ID="ddlAchievementDateByMM" runat="server" Width="100px"></aspxform:XDropDownList>
                                    <aspxform:XTextBox ID="hidMM" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                                <span class="col-1 d-flex align-items-center pl-0 pr-0"><%=PageLangs.Get("EForm020_AchievementDateByMM", "月份")%></span>
                            </div>
                            <aspxform:XTextBox ID="hidAchievementDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblDeptTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-5 ContentB ">
                                <cc1:AutoComplete ID="atcDept" TextField="newFiled" ValueField="deptno"
                                    runat="server" SearchField="deptno,deptabbv,leader,leadername" OnClientSelectedValueChanged="atcDempNoValueChange">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="cocode" HorizontalAlign="Center" Width="100px" Title="公司別" />
                                        <cc1:AutoCompleteColumn BaseFieldName="deptno" HorizontalAlign="Center" Width="120px" Title="部門編號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="deptabbv" HorizontalAlign="Center" Width="100px" Title="部門名稱" />
                                        <cc1:AutoCompleteColumn BaseFieldName="leader" HorizontalAlign="Center" Width="100px" Title="主管工號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="leadername" HorizontalAlign="Center" Width="100px" Title="主管名稱" />
                                    </Columns>
                                </cc1:AutoComplete>

                                <%--<aspxform:XTextBox ID="hidDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>--%>
                                <%--<aspxform:XTextBox ID="hidDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>--%>
                                <aspxform:XTextBox ID="hidGroupDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidGroupDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidLeader" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidLeaderName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblChargeEmpTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-5 ContentB">
                                <cc1:AutoComplete ID="atcChargeEmp" TextField="newFiled" ValueField="empno"
                                    runat="server" SearchField="deptabbv,empno,empnamec" OnClientSelectedValueChanged="atcChargeEmpValueChange">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="deptabbv" HorizontalAlign="Center" Width="100px" Title="部門名稱" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px" Title="員工編號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="100px" Title="員工姓名" />
                                    </Columns>
                                </cc1:AutoComplete>
                                <aspxform:XTextBox ID="hidChargeEmp" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidChargeEmpName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>

                    <div class="mt-4 mb-4">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblTopicTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtTopic" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <table class="table" id="tableD1" runat="server" style="width: 100%">
                            <thead>
                                <tr class="TBborder">
                                    <td class="col-2  bg-gray BorderedA"><%=PageLangs.Get("EForm020_Accountancy", "會計科目")%></td>
                                    <td class="col-auto  bg-gray BorderedA"><%=PageLangs.Get("EForm020_Actual_Amt", "實際金額(仟)")%></td>
                                    <td class="col-auto  bg-gray BorderedA"><%=PageLangs.Get("EForm020_BG_Amt", "積極預算(仟)")%></td>
                                    <td class="col-auto  bg-gray BorderedA"><%=PageLangs.Get("EForm020_Diff_Amt", "差異數")%></td>
                                    <td class="col-auto  bg-gray BorderedA"><%=PageLangs.Get("EForm020_Diff_Rate", "差異率")%></td>
                                    <td class="col-auto  bg-gray BorderedA"><%=PageLangs.Get("EForm020_Ach_Rate", "達成率")%></td>
                                    <td class="col-4  bg-gray BorderedA"><%=PageLangs.Get("EForm020_DifferenceDesc", "差異說明")%></td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr id="trData" class="BorderedA">
                                    <td class="BorderedA text-left pl-0">
                                        <aspxform:XLabel ID="lblacct_attr_name" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="BorderedA text-right pr-0">
                                        <aspxform:XLabel ID="lblActual_Amt" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="BorderedA text-right pr-0">
                                        <aspxform:XLabel ID="lblBG_Amt" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="BorderedA text-right pr-0">
                                        <aspxform:XLabel ID="lblDiff_Amt" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="BorderedA text-right pr-0">
                                        <aspxform:XLabel ID="lblDiff_Rate" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="BorderedA text-right pr-0">
                                        <aspxform:XLabel ID="lblAch_Rate" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="BorderedA text-right">
                                        <aspxform:XTextBox ID="txtDifferenceDesc" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </td>

                                    <td class="BorderedA text-right d-none">
                                        <aspxform:XTextBox ID="hidActual_Amt" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XTextBox ID="hidBG_Amt" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XTextBox ID="hidDiff_Amt" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XTextBox ID="hidDiff_Rate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XTextBox ID="hidAch_Rate" runat="server" HiddenInput="true"></aspxform:XTextBox>

                                        <aspxform:XTextBox ID="hidYM" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XTextBox ID="hidDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XTextBox ID="hidDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XTextBox ID="hidBI_RPT_ID" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XTextBox ID="hidAcct_attr_id" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                            </tfoot>
                        </table>
                        <div></div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray ">
                                <%=PageLangs.Get("EForm020_ImportantDiff", "重大差異")%>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XCheckBox ID="chkImportantDiff" runat="server" ReadOnly="false" checkedValue="1" class="form-check-input" />
                                <span><%=PageLangs.Get("EForm020_chkImportantDiff", "有重大差異追蹤表")%> </span>
                                <aspxform:XTextBox ID="hidIsImportantDiff" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div id="divIsImportantDiff" class="d-none">
                            <div class="row TBborder">
                                <div class="col-2 Title bg-gray">
                                    <%=PageLangs.Get("EForm020_TrackingLastItem", "上期追蹤事項")%>
                                </div>
                                <div class="col-10 ContentB">
                                    <aspxform:XTextBox ID="txtTrackingLastItem" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" MaxLength="1"></aspxform:XTextBox>
                                </div>
                            </div>
                            <div class="row TBborder">
                                <div class="col-2 Title bg-gray">
                                    <%=PageLangs.Get("EForm020_TrackingItem", "本期追蹤事項")%>
                                </div>
                                <div class="col-10 ContentB">
                                    <aspxform:XTextBox ID="txtTrackingItem" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" MaxLength="10"></aspxform:XTextBox>
                                </div>
                            </div>
                            <div class="row TBborder">
                                <div class="col-2 Title bg-gray">
                                    <%=PageLangs.Get("EForm020_ImprovementContent", "因應對策及預計改善進度")%>
                                </div>
                                <div class="col-10 ContentB">
                                    <aspxform:XTextBox ID="txtImprovementContent" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" MaxLength="1500"></aspxform:XTextBox>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- 各表單內容 -->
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
            </div>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
            </div>

        </div>
        <style>
            /*    .BorderedA {
                border: 1px solid ;
            }*/
            /**/ .BorderedA {
                border: 1px solid #b6b6b6;
            }

            .BorderedLR {
                border-left: 1px solid #b6b6b6;
                border-right: 1px solid #b6b6b6;
            }
        </style>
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
                    TopicValue: '<%= PageLangs.Get("eform020_validate_txtTopic","主旨為必填！") %>',
                    DeptNoValue: '<%= PageLangs.Get("eform020_validate_atcDeptNo","業務部門為必填！") %>',
                    ChargeEmpValue: '<%= PageLangs.Get("eform020_validate_atcChargeEmp","負責人員為必填！") %>',
                    FileLengthValue: '<%= PageLangs.Get("eform020_validate_FileUploadError","請上傳相關附加檔案，謝謝！") %>',
                };
                $('#tableD1 tbody').append($('<tr></tr>').attr('id', 'trNoData').addClass('BorderedLR').append($('<td></td>').attr('colspan', '8')));
                $('#trData').addClass('d-none');

                var now = new Date();
                var year = now.getFullYear();
                var mon = now.getMonth() + 1;

                initYYYY(year);
                if (agent.FormTablesByName['FRM020'].Rows[0].AchievementDate != null) {
                    var tempYear = agent.FormTablesByName['FRM020'].Rows[0].AchievementDate.substr(0, 4);
                    var tempMM = agent.FormTablesByName['FRM020'].Rows[0].AchievementDate.substr(5, 2);

                    if (tempYear == now.getFullYear()) {
                        initMM(mon);
                    } else {
                        initMM(12);
                    }
                    $("#ddlAchievementDateByYYYY select option[value=" + tempYear + "]").attr("selected", "selected");
                    $("#ddlAchievementDateByMM select option[value=" + tempMM + "]").attr("selected", "selected");
                } else {
                    initMM(mon);
                }

                if (agent.FormTablesByName['FRM020'].Rows[0].IsImportantDiff != null) {
                    if (agent.FormTablesByName['FRM020'].Rows[0].IsImportantDiff == false) {
                        $('#hidIsImportantDiff').find('input').val('0');
                    } else {
                        $('#hidIsImportantDiff').find('input').val('1');

                    }
                }
                 
                //測試區塊
                //if (agent.FormTablesByName['FRM020'].Rows[0].DeptNo != null) {
                //    //$('#atcDept').find($("input[id*='_txt_Value']")).val(agent.FormTablesByName['FRM020'].Rows[0].DeptNo)
                //    $('#atcDept').find($("input[id*='_txt_Text']")).val(agent.FormTablesByName['FRM020'].Rows[0].DeptNo)
                //}
                //if (agent.FormTablesByName['FRM020'].Rows[0].ChargeEmp != null) {
                //    //$('#atcChargeEmp').find($("input[id*='_txt_Value']")).val(agent.FormTablesByName['FRM020'].Rows[0].ChargeEmp)
                //    $('#atcChargeEmp').find($("input[id*='_txt_Text']")).val(agent.FormTablesByName['FRM020'].Rows[0].ChargeEmp)
                //}
                
                //$('#atcDept').find($("input[id*='_txt_Text']")).val(01510)
                //測試區塊





            });

        </script>
    </form>
</body>
</html>
