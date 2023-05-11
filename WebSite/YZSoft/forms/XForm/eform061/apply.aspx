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
    public string bpStation;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM061";
        var d1Table = "FRM061_D1";

        var srv = new FRM061Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform061_FormName", "新人試用考核表");

        lblNewEmpName.XDataBind = lblNewEmpName.GetBPMBindingString(masterTable);
        lblNewHireDate.XDataBind = lblNewHireDate.GetBPMBindingString(masterTable);
        lblNewDeptName.XDataBind = lblNewDeptName.GetBPMBindingString(masterTable);
        lblNewDutyScript.XDataBind = lblNewDutyScript.GetBPMBindingString(masterTable);
        lblNewEmpNo.XDataBind = lblNewEmpNo.GetBPMBindingString(masterTable);
        lblNewDegreeName.XDataBind = lblNewDegreeName.GetBPMBindingString(masterTable);
        lblAtt_Start.XDataBind = lblAtt_Start.GetBPMBindingString(masterTable);
        lblAtt_End.XDataBind = lblAtt_End.GetBPMBindingString(masterTable);
        lblLate_Times.XDataBind = lblLate_Times.GetBPMBindingString(masterTable);
        lblLate_Score.XDataBind = lblLate_Score.GetBPMBindingString(masterTable);
        lblSick_Times.XDataBind = lblSick_Times.GetBPMBindingString(masterTable);
        lblSick_Score.XDataBind = lblSick_Score.GetBPMBindingString(masterTable);
        lblPersonal_Times.XDataBind = lblPersonal_Times.GetBPMBindingString(masterTable);
        lblPersonal_Score.XDataBind = lblPersonal_Score.GetBPMBindingString(masterTable);
        lblAbsence_Times.XDataBind = lblAbsence_Times.GetBPMBindingString(masterTable);
        lblAbsence_Score.XDataBind = lblAbsence_Score.GetBPMBindingString(masterTable);
        lblAScore.XDataBind = lblAScore.GetBPMBindingString(masterTable);

        //tableD1.SetGridAttr(d1Table);
        //txtItem.XDataBind = txtItem.GetBPMBindingString(d1Table);
        //txtScore.XDataBind = txtScore.GetBPMBindingString(d1Table);
        //txtXUser.XDataBind = txtXUser.GetBPMBindingString(d1Table);

        bpStation = GetBPstation();

        PageInit(srv);
    }

    protected void PageInit(FRM061Service srv)
    {
        System.Data.DataTable dtItems = srv.GetScoreItemsByCocode("A");
        rptScoreItems.DataSource = dtItems;
        rptScoreItems.DataBind();

        //listCount.Value = dtItems.Rows.Count.ToString();
    }

    protected void rptScoreItems_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var formData = GetFormData<Form061Data>();
        var srv = new FRM061Service(_dbSrv);
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Repeater rptItemTypes = e.Item.FindControl("rptItemTypes") as Repeater;
            TextBox tbScored = e.Item.FindControl("tbScored") as TextBox;
            System.Data.DataRowView rowv = (System.Data.DataRowView)e.Item.DataItem;
            var item = rowv["item"];
            System.Data.DataTable dt = srv.GetTypesByItem(LoginUser.CoCode, item.ToString());
            if (dt.Rows.Count > 0)
            {
                rptItemTypes.DataSource = dt;
                rptItemTypes.DataBind();
            }
            tbScored.Attributes["title"] = "tbScored_" + item;
            tbScored.Attributes["onkeyup"] = "";

            if (bpStation == "B" || bpStation == "D")
            {
                tbScored.Enabled = true;
            }
            else
            {
                tbScored.Enabled = false;
            }
        }
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform061_FormName", "新人試用考核表")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform061.js?20230505001"></script>
    <style>
        .rowSpanItem input, .rowSpanItem span {
            margin-top: 5rem;
        }

        .scoredInput {
            height: 30px;
            width: 50px;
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
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform061_HireDate", "新進人員")%></span>
                        </div>
                        <div class="col-4 ContentA AlignC">
                            <aspxform:XLabel ID="lblNewEmpName" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform061_HireDate", "到職日期")%></span>
                        </div>
                        <div class="col-4 ContentA AlignC">
                            <aspxform:XLabel ID="lblNewHireDate" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform061_HireDate", "部門")%></span>
                        </div>
                        <div class="col-4 ContentA AlignC">
                            <aspxform:XLabel ID="lblNewDeptName" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform061_HireDate", "職稱")%></span>
                        </div>
                        <div class="col-4 ContentA AlignC">
                            <aspxform:XLabel ID="lblNewDutyScript" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform061_HireDate", "員工編號")%></span>
                        </div>
                        <div class="col-4 ContentA AlignC">
                            <aspxform:XLabel ID="lblNewEmpNo" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform061_HireDate", "學歷")%></span>
                        </div>
                        <div class="col-4 ContentA AlignC">
                            <aspxform:XLabel ID="lblNewDegreeName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <br />
                    <asp:Repeater ID="rptScoreItems" runat="server" OnItemDataBound="rptScoreItems_ItemDataBound">
                        <HeaderTemplate>
                            <div class="row TBborder">
                                <div class="col-1 Title bg-light-gray">
                                    <span>項目</span>
                                </div>
                                <div class="col-10 bg-light-gray Border-left">
                                    <div class="row">
                                        <div class="col-10 Title">考核項目說明</div>
                                        <div class="col-2 Title Border-left">評分參考</div>
                                    </div>
                                </div>
                                <div class="col-1 Title bg-light-gray Border-left">評分</div>
                            </div>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <div class="row TBborder <%# Container.ItemIndex % 2 == 0 ? "bg-white" : "bg-light-gray" %>" title="<%#Eval("Item") %>" name="scoreItem">
                                <div class="col-1 ContentB rowSpanItem <%# Container.ItemIndex % 2 == 0 ? "bg-white" : "bg-light-gray" %>" title="<%#Eval("Item") %>" style="z-index: 100;">
                                    <span><%#Eval("ItemName") %> <%#Eval("Proportion") %>%</span>
                                </div>
                                <div class="col-10 Border-left">
                                    <asp:Repeater ID="rptItemTypes" runat="server">
                                        <ItemTemplate>
                                            <div class="row Border-bottom">
                                                <div class="col-2 Title"><%#Eval("Type") %></div>
                                                <div class="col-8 ContentB Border-left"><span style="margin-top: 5px;"><%#Eval("TypeDescription") %></span></div>
                                                <div class="col-2 Title Border-left"><%#Eval("Lower") %> ~ <%#Eval("Upper") %></div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                                <div class="col-1 rowSpanItem Border-left <%# Container.ItemIndex % 2 == 0 ? "bg-white" : "bg-light-gray" %>" title="<%#Eval("Item") %>" style="z-index: 100;">
                                    <asp:TextBox ID="tbScored" runat="server" CssClass="scoredInput" />
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    <div class="row TBborder">
                        <div class="col-1 Title bg-light-gray" style="z-index: 100;">出勤狀況</div>
                        <div class="col-10 bg-light-gray Border-left">
                            <div class="row">
                                <div class="col-10">
                                    <div class="row Border-bottom">
                                        <div class="col-12 Title">統計日期 （<aspxform:XLabel ID="lblAtt_Start" runat="server"></aspxform:XLabel>～<aspxform:XLabel ID="lblAtt_End" runat="server"></aspxform:XLabel>）</div>
                                    </div>
                                    <div class="row Border-bottom">
                                        <div class="col Title">遲到</div>
                                        <div class="col Title Border-left">病假</div>
                                        <div class="col Title Border-left">事假</div>
                                        <div class="col Title Border-left">曠職</div>
                                        <div class="col Title Border-left">總扣分(A)</div>
                                    </div>
                                    <div class="row">
                                        <div class="col Title">
                                            <aspxform:XLabel ID="lblLate_Times" runat="server"></aspxform:XLabel>次
                                    扣<aspxform:XLabel ID="lblLate_Score" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col Title Border-left">
                                            <aspxform:XLabel ID="lblSick_Times" runat="server"></aspxform:XLabel>時
                                    扣<aspxform:XLabel ID="lblSick_Score" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col Title Border-left">
                                            <aspxform:XLabel ID="lblPersonal_Times" runat="server"></aspxform:XLabel>時
                                    扣<aspxform:XLabel ID="lblPersonal_Score" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col Title Border-left">
                                            <aspxform:XLabel ID="lblAbsence_Times" runat="server"></aspxform:XLabel>時
                                    扣<aspxform:XLabel ID="lblAbsence_Score" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col Title Border-left" id="divApartTotal">
                                            <aspxform:XLabel ID="lblAScore" runat="server"></aspxform:XLabel>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-2 Title Border-left">合計 (B)</div>
                            </div>
                        </div>
                        <div class="col-1 Title bg-gray" id="divBpartTotal"></div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-1 Title bg-light-gray"></div>
                        <div class="col-10 bg-light-gray">
                            <div class="row">
                                <div class="col-10"></div>
                                <div class="col-2 Title bg-light-gray Border-left">總分 (B-A)</div>
                            </div>
                        </div>
                        <div class="col-1 bg-gray"></div>
                    </div>
                    <br />
                    <%--<div>
                        <div class="row TBborder">
                            <div class="col Title">單位主管評語：</div>
                        </div>
                        <div class="row TBborder">
                            <textarea></textarea>
                            <input type="radio" /><span>正式任用</span>，是否調薪<input type="radio" />是(請會計部提供『薪資核定表』)<input type="radio" />否
                            <input type="radio" /><span>不予任用</span>
                            <input type="radio" /><span>延長試用期</span>，至
                        </div>
                    </div>--%>
                    <div class="mt-4">
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                    <%--<div style="display: block;">
                        <input id="listCount" runat="server" />
                        <table id="tableD1" runat="server" class="w-100">
                            <tbody>
                                <tr>
                                    <th style="background: #f6f6f6;">#</th>
                                    <th style="background: #f6f6f6;">Item</th>
                                    <th style="background: #f6f6f6;">Score</th>
                                    <th style="background: #f6f6f6;">XUser</th>
                                </tr>
                                <tr>
                                    <td>
                                        <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtItem" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtScore" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtXUser" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>--%>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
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
            ////表單載入後事件
            //var grid = agent.findGridFromTableName('', 'FRM061_D1');
            //var $count = $('#listCount').val();
            //var domCount = grid.getBlockCountDom();

            //if ($count != domCount) {
            //    for (var i = 0; i < parseInt($count) - 1; i++) {
            //        grid.appendBlock(0);
            //    }
            //}
            //fillD1Table();

        });
        validateMsg = {
            txtTopicValue: '<%= PageLangs.Get("eform061_validate_txtTopic","請填寫主旨") %>',
            txtDescContentValue: '<%= PageLangs.Get("eform061_validate_txtDescContent","請填寫意見") %>',
            CosignUserValue: '<%= PageLangs.Get("eform061_validate_CosignUser","請填寫會簽人員") %>',
            txtCocodeValue: '<%= PageLangs.Get("eform061_validate_txtCocode","公司別為必填欄位!")%>',
            txtEmpNameCValue: '<%= PageLangs.Get("eform061_validate_txtEmpNameC","中文姓名為必填欄位!")%>',
            txtEmpNameEValue: '<%= PageLangs.Get("eform061_validate_txtEmpNameE","英文姓名為必填欄位!")%>',
            txtEmpNoValue: '<%= PageLangs.Get("eform061_validate_txtEmpNo","工號為必填欄位!")%>',
            txtGenderValue: '<%= PageLangs.Get("eform061_validate_txtGender","性別為必填欄位!")%>',
            txtDutyScriptValue: '<%= PageLangs.Get("eform061_validate_txtDutyScript","職位為必填欄位!")%>',
            txtDeptValue: '<%= PageLangs.Get("eform061_validate_txtDept","所屬部門為必填欄位!")%>',
            txtLocationValue: '<%= PageLangs.Get("eform061_validate_txtLocation","報到地點為必填欄位!")%>',
            txtLeaderValue: '<%= PageLangs.Get("eform061_validate_txtLeader","直屬主管為必填欄位!")%>',
            txtAssistValue: '<%= PageLangs.Get("eform061_validate_txtAssist","輔導員為必填欄位!")%>',
            txtMobileValue: '<%= PageLangs.Get("eform061_validate_txtMobile","手機為必填欄位!")%>',
            txtMailRequireValue: '<%= PageLangs.Get("eform061_validate_txtMailRequire","是否需要Mail為必填欄位!")%>',
            txtCardVersionValue: '<%= PageLangs.Get("eform061_validate_txtCardVersion","名片印製版本為必填欄位!")%>',
            txtCardEmpNameValue: '<%= PageLangs.Get("eform061_validate_txtCardEmpName","名片印製中英文姓名為必填欄位!")%>',
            txtCardDeptValue: '<%= PageLangs.Get("eform061_validate_txtCardDept","名片印製部門中英文名為必填欄位!")%>',
            txtCardDutyScriptValue: '<%= PageLangs.Get("eform061_validate_txtCardDutyScript","名片印製中英文職稱為必填欄位!")%>',
            txtCardExtNumberValue: '<%= PageLangs.Get("eform061_validate_txtCardExtNumber","名片印製分機為必填欄位!")%>',
            txtMobileValue: '<%= PageLangs.Get("eform061_validate_txtMobile","名片印製行動電話為必填欄位!")%>',
        };
        valueText = {
            MaleText: '<%= PageLangs.Get("eform061_Gender_Male", "男")%>',
            FemaleText: '<%= PageLangs.Get("eform061_Gender_Female", "女")%>',
            NeedText: '<%= PageLangs.Get("eform061_MoreAccounts_YES", "需要")%>',
            NotNeedText: '<%= PageLangs.Get("eform061_MoreAccounts_NO", "不需要")%>',
        };
    </script>
</body>
</html>
