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
        var masterTable = "FRM205";
        var d1Table = "FRM205_D1";
        var srv = new FRM205Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform205_FormName", "新進人員報到通知單");

        lblHireDate.XDataBind = lblHireDate.GetBPMBindingString(masterTable);
        lblNewCoName.XDataBind = lblNewCoName.GetBPMBindingString(masterTable);
        lblEmpNameC.XDataBind = lblEmpNameC.GetBPMBindingString(masterTable);
        lblEmpNameE.XDataBind = lblEmpNameE.GetBPMBindingString(masterTable);
        lblEmpNo.XDataBind = lblEmpNo.GetBPMBindingString(masterTable);
        lblGenderText.XDataBind = lblGenderText.GetBPMBindingString(masterTable);
        lblDutyScript.XDataBind = lblDutyScript.GetBPMBindingString(masterTable);
        lblDeptName.XDataBind = lblDeptName.GetBPMBindingString(masterTable);
        lblLocation.XDataBind = lblLocation.GetBPMBindingString(masterTable);
        lblLeader.XDataBind = lblLeader.GetBPMBindingString(masterTable);
        lblLeaderName.XDataBind = lblLeaderName.GetBPMBindingString(masterTable);
        lblAssist.XDataBind = lblAssist.GetBPMBindingString(masterTable);
        lblAssistName.XDataBind = lblAssistName.GetBPMBindingString(masterTable);
        lblComputerText.XDataBind = lblComputerText.GetBPMBindingString(masterTable);
        lblMobilePhone.XDataBind = lblMobilePhone.GetBPMBindingString(masterTable);
        lblMailRequireText.XDataBind = lblMailRequireText.GetBPMBindingString(masterTable);
        lblCardVersion.XDataBind = lblCardVersion.GetBPMBindingString(masterTable);
        lblCardEmpName.XDataBind = lblCardEmpName.GetBPMBindingString(masterTable);
        lblCardDeptName.XDataBind = lblCardDeptName.GetBPMBindingString(masterTable);
        lblCardDutyScript.XDataBind = lblCardDutyScript.GetBPMBindingString(masterTable);
        lblCardExtNumber.XDataBind = lblCardExtNumber.GetBPMBindingString(masterTable);
        lblCardMobile.XDataBind = lblCardMobile.GetBPMBindingString(masterTable);
        lblHireDateDayOfWeek.XDataBind = lblHireDateDayOfWeek.GetBPMBindingString(masterTable);
        lblRemark.XDataBind = lblRemark.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        txtJob.XDataBind = txtJob.GetBPMBindingString(d1Table);
        txtUndertaker.XDataBind = txtUndertaker.GetBPMBindingString(d1Table);
        txtResult.XDataBind = txtResult.GetBPMBindingString(d1Table);
        txtXUser.XDataBind = txtXUser.GetBPMBindingString(d1Table);
        txtXDatetime.XDataBind = txtXDatetime.GetBPMBindingString(d1Table);
        
        PageInit(srv);
    }
    protected void PageInit(FRM205Service srv)
    {
        var formData = GetFormData<Form205Data>();
        var cocode = formData.FRM205.CoCode;
        System.Data.DataTable dtPrework = srv.GetPreworksByCocode(cocode);

        rptPrework.DataSource = dtPrework;
        rptPrework.DataBind();
    }
    protected void rptPrework_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        var formData = GetFormData<Form205Data>();
        var cocode = formData.FRM205.CoCode;
        var srv = new FRM205Service(_dbSrv);
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            RadioButtonList rbtPreworkItem = e.Item.FindControl("rbtPreworkItem") as RadioButtonList;
            System.Data.DataRowView rowv = (System.Data.DataRowView)e.Item.DataItem;
            var Job = rowv["Job"].ToString();
            var Undertaker = rowv["Undertaker"].ToString();
            System.Data.DataTable dt = srv.GetPreworkItemByJob(cocode, Job);
            if (dt.Rows.Count > 0)
            {
                rbtPreworkItem.DataSource = dt;
                rbtPreworkItem.DataBind();
                rbtPreworkItem.Enabled = false;

                if (Undertaker == LoginUser.UserID || formData.APP_EFORM_COMMON.ApplyEmpNo == LoginUser.UserID)
                {
                    rbtPreworkItem.Enabled = true;
                }
                //座位安排
                else if (Job == "SeatType")
                {
                    if (formData.FRM205.Leader == LoginUser.UserID)
                    {
                        rbtPreworkItem.Enabled = true;
                    }
                }
                //新人輔導確認表
                else if (Job == "FormType")
                {
                    if (formData.FRM205.Leader == LoginUser.UserID || formData.FRM205.Assist == LoginUser.UserID)
                    {
                        rbtPreworkItem.Enabled = true;
                    }
                }

                var currentRow = formData.FRM205_D1.Where(w => w.Job == Job).FirstOrDefault();
                if (currentRow != null)
                {
                    rbtPreworkItem.SelectedValue = currentRow.Result;
                }
            }
        }
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform205_FormName", "新人報到通知單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform205.js?20250709001"></script>
    <style>
        .Title1 {
            background-color: #f0ffff;
        }

        .Title2 {
            background-color: #DAF0F2;
            text-align: left !important;
        }

        .tr-box {
            margin-top: 5px;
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
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>

                    <div class="row TBborder Title Title1">
                        <span><%=PageLangs.Get("eform205_FormMainTitle", "新進人員報到通知單")%></span>
                    </div>
                    <%--第一部分--%>
                    <div class="row TBborder Title Title2">
                        <span><%=PageLangs.Get("eform205_FormSubTitle_1", "一、新進人員基本資料")%></span>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_HireDate", "報到日期")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblHireDate" runat="server"></aspxform:XLabel>
                            <span style="margin-top: 2px;">(</span><aspxform:XLabel ID="lblHireDateDayOfWeek" runat="server"></aspxform:XLabel><span style="margin-top: 2px;">)</span>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_CoCode", "公司別")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblNewCoName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_EmpNameC", "中文姓名")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblEmpNameC" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_EmpNameE", "英文姓名")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblEmpNameE" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_EmpNo", "工號")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblEmpNo" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_Gender", "性別")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblGenderText" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_DutyScript", "職位")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblDutyScript" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_Dept", "所屬部門")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblDeptName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_Location", "報到地點")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblLocation" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_Leader", "直屬主管")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblLeader" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblLeaderName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_Assist", "生活輔導員")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblAssist" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblAssistName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_ComputerType", "電腦類型")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblComputerText" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_Mobile", "手機")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblMobilePhone" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_MailRequire", "Mail需求")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblMailRequireText" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform205_Remark", "備註")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblRemark" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <%--報到前置作業--%>
                    <div class="row TBborder Title Title2">
                        <span><%=PageLangs.Get("eform205_FormSubTitle_2", "二、報到前置作業")%></span>
                    </div>
                    <asp:Repeater ID="rptPrework" runat="server" OnItemDataBound="rptPrework_ItemDataBound">
                        <HeaderTemplate>
                            <div class="row TBborder">
                                <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_JobName", "作業明細")%></div>
                                <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_Undertaker", "承辦同仁")%></div>
                                <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_Checklist", "前置作業檢核")%></div>
                            </div>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <div class="row TBborder" name="jobtype">
                                <div class="col Title bg-gray" title="<%#Eval("Job") %>"><%#Eval("JobName") %></div>
                                <div class="col Title bg-gray" title="<%#Eval("Undertaker") %>"><%#Eval("UndertakerName") %></div>
                                <div class="col Title">
                                    <asp:RadioButtonList ID="rbtPreworkItem" runat="server" DataValueField="Item" DataTextField="ItemName" RepeatDirection="Horizontal" />
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    <br />
                    <%--名片印製資料--%>
                    <div class="row TBborder Title Title2">
                        <span><%=PageLangs.Get("eform205_CardInfo", "名片印製資料")%></span>
                    </div>
                    <div class="row TBborder">
                        <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_CardVersion", "名片版本")%></div>
                        <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_CardEmpName", "中英文姓名")%></div>
                        <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_CardDeptName", "中英文部門名")%></div>
                        <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_CardDutyScript", "中英文職稱")%></div>
                        <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_CardExtNumber", "分機")%></div>
                        <div class="col Title" style="background-color: #f0ffff;"><%=PageLangs.Get("eform205_CardMobile", "行動電話")%></div>
                    </div>
                    <div class="row TBborder">
                        <div class="col Title">
                            <aspxform:XLabel ID="lblCardVersion" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col Title">
                            <aspxform:XLabel ID="lblCardEmpName" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col Title">
                            <aspxform:XLabel ID="lblCardDeptName" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col Title">
                            <aspxform:XLabel ID="lblCardDutyScript" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col Title">
                            <aspxform:XLabel ID="lblCardExtNumber" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col Title">
                            <aspxform:XLabel ID="lblCardMobile" runat="server"></aspxform:XLabel>
                        </div>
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

                    <div style="display: none;">
                        <table id="tableD1" runat="server" class="w-100">
                            <tbody>
                                <tr>
                                    <th style="background: #f6f6f6;">#</th>
                                    <th style="background: #f6f6f6;">Job</th>
                                    <th style="background: #f6f6f6;">Undertaker</th>
                                    <th style="background: #f6f6f6;">Result</th>
                                    <th style="background: #f6f6f6;">XUser</th>
                                </tr>
                                <tr>
                                    <td>
                                        <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtJob" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtUndertaker" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtResult" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtXUser" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtXDatetime" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </setion>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
        <script type="text/javascript">
            TOPCO.FnBeforeSubmit = function (data) {
                return approveDoTransaction(data);
            }

            TOPCO.FnsReady.push(function () {

            });
            Common = {
                FormTitle: '<%= PageLangs.Get("eform205_FormName", "新人報到通知單") %>'
            };
        </script>
    </form>
</body>
</html>
