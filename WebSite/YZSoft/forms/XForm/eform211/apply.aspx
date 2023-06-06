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
    Form211Data formData;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM211";
        var d1Table = "FRM211_D1";
        formData = GetFormData<Form211Data>();
        bpStation = GetBPstation();

        var srv = new FRM211Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform211_FormName", "消防系統檢查完工通知單");

        ddlReceiverEnvi.DataSource = srv.GetReceiver(formData.FRM211.Customer, "0");
        ddlReceiverEnvi.DataBind();
        ddlReceiverProj.DataSource = srv.GetReceiver(formData.FRM211.Customer, "1");
        ddlReceiverProj.DataBind();

        lblFileName.XDataBind = lblFileName.GetBPMBindingString(masterTable);
        lblSystemModel.XDataBind = lblSystemModel.GetBPMBindingString(masterTable);
        lblSystemType.XDataBind = lblSystemType.GetBPMBindingString(masterTable);
        lblCustomer.XDataBind = lblCustomer.GetBPMBindingString(masterTable);
        lblFactory.XDataBind = lblFactory.GetBPMBindingString(masterTable);
        lblCheckDate.XDataBind = lblCheckDate.GetBPMBindingString(masterTable);
        lblUnit.XDataBind = lblUnit.GetBPMBindingString(masterTable);
        lblCheckUnit.XDataBind = lblCheckUnit.GetBPMBindingString(masterTable);
        lblInspector.XDataBind = lblInspector.GetBPMBindingString(masterTable);
        ddlReceiverEnvi.XDataBind = ddlReceiverEnvi.GetBPMBindingString(masterTable, colName: "ReceiverEnviMail");
        hidReceiverEnvi.XDataBind = hidReceiverEnvi.GetBPMBindingString(masterTable, colName: "ReceiverEnvi");
        ddlReceiverProj.XDataBind = ddlReceiverProj.GetBPMBindingString(masterTable, colName: "ReceiverProjMail");
        hidReceiverProj.XDataBind = hidReceiverProj.GetBPMBindingString(masterTable, colName: "ReceiverProj");
        
        hidReceiverEnvi.Express = string.Format("javascript('ReceiverValueChange',{0})", ddlReceiverEnvi.XDataBind);
        hidReceiverEnvi.HiddenExpress = string.Format("javascript('ReceiverValueChange',{0})", ddlReceiverEnvi.XDataBind);
        hidReceiverProj.Express = string.Format("javascript('ReceiverValueChange',{0})", ddlReceiverProj.XDataBind);
        hidReceiverProj.HiddenExpress = string.Format("javascript('ReceiverValueChange',{0})", ddlReceiverProj.XDataBind);

        hfJsonFormData.Value = GetJsonFormData<Form211Data>();

        PageInit(srv);
    }

    protected void PageInit(FRM211Service srv)
    {
        var taskId = formData.FRM211.TaskID;

        System.Data.DataTable dt = srv.GetCheckItemsByTaskID(taskId);
        rptDeviceResult.DataSource = dt;
        rptDeviceResult.DataBind();
    }

    protected void rptDeviceResult_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            HtmlGenericControl spanCheckResult = e.Item.FindControl("spanCheckResult") as HtmlGenericControl;
            Literal litErrorDetail = e.Item.FindControl("litErrorDetail") as Literal;
            System.Data.DataRowView rowv = (System.Data.DataRowView)e.Item.DataItem;
            var devicename = rowv["devicename"].ToString();

            if (formData.FRM211_D1.Where(w => w.DeviceName == devicename && w.CheckResult == "X").Count() == 0)
            {
                spanCheckResult.InnerHtml = "正常";
            }
            else
            {
                var errorDetail = formData.FRM211_D1.Where(w => w.DeviceName == devicename && w.CheckResult == "X");
                spanCheckResult.InnerHtml = "異常 " + errorDetail.Count() + " 項";
                spanCheckResult.Attributes["onclick"] = "showErrorDetail('" + devicename + "');";
                spanCheckResult.Attributes["style"] = "color: red; cursor: pointer;";
                var errorDetailHTML = "";
                foreach (var item in errorDetail)
                {
                    errorDetailHTML += "<div id=\"divErrorDetail_" + devicename + "\" class=\"hidden\" style=\"width: 90%; margin: 1rem 5rem;\">";
                    errorDetailHTML += "    <div class=\"row TBborder\">";
                    errorDetailHTML += "        <div class=\"col Title\" style=\"background-color: #DDDDDD;\">檢查項目</div>";
                    errorDetailHTML += "        <div class=\"col Title\" style=\"background-color: #DDDDDD;\">檢查結果</div>";
                    errorDetailHTML += "    </div>";
                    errorDetailHTML += "    <div class=\"row TBborder\">";
                    errorDetailHTML += "        <div class=\"col Title\">" + item.CheckItem + "</div>";
                    errorDetailHTML += "        <div class=\"col Title\">" + item.CheckResult + "</div>";
                    errorDetailHTML += "    </div>";
                    errorDetailHTML += "</div>";
                }
                litErrorDetail.Text = errorDetailHTML;
            }
        }
    }
    public string GetResult(string deviceName)
    {
        if (formData.FRM211_D1.Where(w => w.DeviceName == deviceName && w.CheckResult == "X").Count() == 0)
        {
            return "正常";
        }
        else
        {
            var errorCount = formData.FRM211_D1.Where(w => w.DeviceName == deviceName && w.CheckResult == "X").Count();
            return "異常" + errorCount + "項";
        }
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform211_FormName", "消防系統檢查完工通知單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform211.js?20230605001"></script>
    <style>
        .rowSpanItem input, .rowSpanItem span {
            margin-top: 5rem;
        }

        .scoredInput {
            height: 30px;
            width: 50px;
        }

        .hidden {
            display: none;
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
                            <span><%=PageLangs.Get("eform211_attach", "附件")%></span>
                        </div>
                        <div class="col-10 ContentA AlignC">
                            <aspxform:XLabel ID="lblFileName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform211_system_model", "消防系統型號")%></span>
                        </div>
                        <div class="col-10 ContentA AlignC">
                            <aspxform:XLabel ID="lblSystemModel" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform211_system_type", "消防系統種類及劑量")%></span>
                        </div>
                        <div class="col-10 ContentA AlignC">
                            <aspxform:XLabel ID="lblSystemType" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform211_customer", "使用單位")%></span>
                        </div>
                        <div class="col-10 ContentA AlignC">
                            <aspxform:XLabel ID="lblCustomer" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform211_factory", "客戶廠區")%></span>
                        </div>
                        <div class="col-10 ContentA AlignC">
                            <aspxform:XLabel ID="lblFactory" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform211_check_date", "檢查日期")%></span>
                        </div>
                        <div class="col-10 ContentA AlignC">
                            <aspxform:XLabel ID="lblCheckDate" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform211_unit", "單位")%></span>
                        </div>
                        <div class="col-10 ContentA AlignC">
                            <aspxform:XLabel ID="lblUnit" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform211_check_unit", "檢查單位")%></span>
                        </div>
                        <div class="col-10 ContentA AlignC">
                            <aspxform:XLabel ID="lblCheckUnit" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform211_inspector", "檢查者")%></span>
                        </div>
                        <div class="col-10 ContentA AlignC">
                            <aspxform:XLabel ID="lblInspector" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform211_receiver_envi", "發送對象(環安)")%></span>
                        </div>
                        <div class="col-10 ContentA AlignC">
                            <aspxform:XDropDownList ID="ddlReceiverEnvi" DataValueField="ContactMail" DataTextField="Contact" runat="server" CssClass="w-25"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidReceiverEnvi" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform211_receiver_proj", "發送對象(工程)")%></span>
                        </div>
                        <div class="col-10 ContentA AlignC">
                            <aspxform:XDropDownList ID="ddlReceiverProj" DataValueField="ContactMail" DataTextField="Contact" runat="server" CssClass="w-25"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidReceiverProj" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <asp:Repeater ID="rptDeviceResult" runat="server" OnItemDataBound="rptDeviceResult_ItemDataBound">
                            <HeaderTemplate>
                                <div class="row TBborder">
                                    <div class="col Title" style="background-color: #DDDDDD;"><%=PageLangs.Get("eform211_DeviceName", "設備名稱")%></div>
                                    <div class="col Title" style="background-color: #DDDDDD;"><%=PageLangs.Get("eform211_CheckResult", "檢查結果")%></div>
                                </div>
                            </HeaderTemplate>
                            <ItemTemplate>
                                <div class="row TBborder">
                                    <div class="col Title"><%#Eval("DeviceName") %></div>
                                    <div class="col Title"><span id="spanCheckResult" runat="server"></span></div>
                                </div>
                                <asp:Literal ID="litErrorDetail" runat="server" />
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform211_advise", "建議事項")%></span>
                        </div>
                        <div class="col-10 ContentA AlignC">
                        </div>
                    </div>
                    <br />
                    <div class="mt-4">
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                    <div style="display: none;">
                        <input type="hidden" id="hfJsonFormData" runat="server">
                        <aspxform:XTextBox ID="txtReceiverEnvi" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtReceiverEnviMail" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtReceiverProj" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtReceiverProjMail" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                    </div>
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
            //表單載入後事件
            var tempData = $("#hfJsonFormData").val();
            var loadedData = Ext.decode(tempData);

        });
        validateMsg = {
            ddlReceiverEnviEmpty:'<%= PageLangs.Get("eform211_validate_ddlReceiverEnvi","請選擇通知對象(環工)") %>',
            ddlReceiverProjEmpty:'<%= PageLangs.Get("eform211_validate_ddlReceiverProj","請選擇通知對象(工程)") %>',
        };
        valueText = {
            ModifySalaryTaiwan: '<%= PageLangs.Get("eform211_ModifySalary_TW", "請會計部提供『薪資核定表』")%>',
        };
    </script>
</body>
</html>
