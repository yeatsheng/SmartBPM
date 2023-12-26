<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">

    //業績預估年月
    public string leftMonth = "";
    public string middleMonth = "";
    public string rightMonth = "";
    //目標
    //部門營業費用
    public string targetLeftDeptCost = "-";
    public string targetMiddleDeptCost = "-";
    public string targetRightDeptCost = "-";
    //部門營業收入
    public string targetLeftDeptRev = "-";
    public string targetMiddleDeptRev = "-";
    public string targetRightDeptRev = "-";
    //部門營業利益
    public string targetLeftDeptProfit = "-";
    public string targetMiddleDeptProfit = "-";
    public string targetRightDeptProfit = "-";
    //上次預估
    //部門營業費用
    public string lastestiLeftDeptCost = "-";
    public string lastestiMiddleDeptCost = "-";
    public string lastestiRightDeptCost = "-";
    //部門營業收入
    public string lastestiLeftDeptRev = "-";
    public string lastestiMiddleDeptRev = "-";
    public string lastestiRightDeptRev = "-";
    //部門營業利益
    public string lastestiLeftDeptProfit = "-";
    public string lastestiMiddleDeptProfit = "-";
    public string lastestiRightDeptProfit = "-";
    //使用貨幣
    public string currency = "新台幣";

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM210";
        var d1Table = "FRM210_D1";
        var srv = new FRM210Service(_dbSrv);

        uceFormHeader.FormName = PageLangs.Get("eform210_FormName", "當月業績預估表單");

        txtYear.XDataBind = txtYear.GetBPMBindingString(masterTable);
        txtMonth.XDataBind = txtMonth.GetBPMBindingString(masterTable);
        lblRemark.XDataBind = lblRemark.GetBPMBindingString(masterTable);
        txtCocode.XDataBind = txtCocode.GetBPMBindingString(masterTable);
        txtDeptNo.XDataBind = txtDeptNo.GetBPMBindingString(masterTable);
        txtDeptName.XDataBind = txtDeptName.GetBPMBindingString(masterTable);
        lblDeptName.XDataBind = lblDeptName.GetBPMBindingString(masterTable);
        txtLeaderNo.XDataBind = txtLeaderNo.GetBPMBindingString(masterTable);
        txtLeaderName.XDataBind = txtLeaderName.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        txtProductNo.XDataBind = txtProductNo.GetBPMBindingString(d1Table);
        txtProductName.XDataBind = txtProductName.GetBPMBindingString(d1Table);
        txtYear_D.XDataBind = txtYear_D.GetBPMBindingString(d1Table);
        txtMonth_D.XDataBind = txtMonth_D.GetBPMBindingString(d1Table);
        txtRevEsti.XDataBind = txtRevEsti.GetBPMBindingString(d1Table);
        txtGrossEsti.XDataBind = txtGrossEsti.GetBPMBindingString(d1Table);

        PageInit(srv);
    }
    protected void PageInit(FRM210Service srv)
    {
        var formData = GetFormData<Form210Data>();
        var idx = 0;

        var nowYear = Convert.ToInt16(formData.FRM210.Year);
        var nowMonth = Convert.ToInt16(formData.FRM210.Month).ToString("00");
        var nowDT = Convert.ToDateTime(nowYear + "/" + nowMonth + "/01");
        leftMonth = srv.GetMonthFormatByLanguage(nowDT, LoginUser.Language);
        var ym = nowDT.ToString("yyyyMM");

        var cocode = formData.FRM210.CoCode;
        var deptno = formData.FRM210.DeptNo;
        var deptname = formData.FRM210.DeptName;
        
        currency = srv.GetCurrencyByCocode(cocode, LoginUser.Language);

        System.Data.DataTable dt = srv.GetMainItemByDept(cocode, ym, deptno, deptname);
        var lastestis = srv.GetLastEstimate(cocode, deptno, ym);

        dt = srv.AppendLastEstimate(dt, lastestis);
        dt = srv.AppendThisEstimate(dt, formData);
        dt = srv.FormateDataTable(dt);

        rptProduct.DataSource = dt;
        rptProduct.DataBind();

        mainitemCount.Value = (dt.Rows.Count * 3 + 9).ToString();

        //部門營業費用/收入/利益 目標
        var deptInfo = srv.GetDeptBudgetInfo(cocode, ym, deptno).ToList();

        targetLeftDeptCost = deptInfo[0].ExpBudget.ToString("N0");
        targetLeftDeptRev = deptInfo[0].RevBG.ToString("N0");
        targetLeftDeptProfit = deptInfo[0].ProfitBG.ToString("N0");

        //部門營業費用/收入/利益 上次預估
        if (lastestis.Any())
        {
            #region 填入部門營業費用/營業收入/營業利益之上次預估
            idx = 0;
            foreach (var item in lastestis.Where(w => w.ProductNo == "DEPTCOST").OrderBy(o => o.Year).ThenBy(o => o.Month))
            {
                if (idx == 0)
                {
                    lastestiLeftDeptCost = item.RevEsti.ToString("N0");
                }
                idx++;
            }
            idx = 0;
            foreach (var item in lastestis.Where(w => w.ProductNo == "DEPTREV").OrderBy(o => o.Year).ThenBy(o => o.Month))
            {
                if (idx == 0)
                {
                    lastestiLeftDeptRev = item.RevEsti.ToString("N0");
                }
                idx++;
            }
            idx = 0;
            foreach (var item in lastestis.Where(w => w.ProductNo == "DEPTPROFIT").OrderBy(o => o.Year).ThenBy(o => o.Month))
            {
                if (idx == 0)
                {
                    lastestiLeftDeptProfit = item.RevEsti.ToString("N0");
                }
                idx++;
            }
            #endregion
        }

        #region 填入部門營業費用/營業收入/營業利益之預估值
        idx = 0;
        foreach (var item in formData.FRM210_D1.Where(w => w.ProductNo == "DEPTCOST").OrderBy(o => o.Year_D).ThenBy(o => o.Month_D))
        {
            if (idx == 0)
            {
                lblLeftDeptCostEsti.Text = item.RevEsti.ToString("N0");
                lblLeftCostRate.Text = item.RevEsti > 0 && deptInfo[idx].ExpBudget > 0 ? (item.RevEsti / deptInfo[idx].ExpBudget * 100).ToString("F0") + "%" : "-";
            }
            idx++;
        }
        idx = 0;
        foreach (var item in formData.FRM210_D1.Where(w => w.ProductNo == "DEPTREV").OrderBy(o => o.Year_D).ThenBy(o => o.Month_D))
        {
            if (idx == 0)
            {
                lblLeftRevEsti.Text = item.RevEsti.ToString("N0");
                lblLeftRevRate.Text = item.RevEsti > 0 && deptInfo[idx].RevBG > 0 ? (item.RevEsti / deptInfo[idx].RevBG * 100).ToString("F0") + "%" : "-";
            }
            idx++;
        }
        idx = 0;
        foreach (var item in formData.FRM210_D1.Where(w => w.ProductNo == "DEPTPROFIT").OrderBy(o => o.Year_D).ThenBy(o => o.Month_D))
        {
            if (idx == 0)
            {
                lblLeftProfitEsti.Text = item.RevEsti.ToString("N0");
                lblLeftProfitRate.Text = item.RevEsti > 0 && deptInfo[idx].ProfitBG > 0 ? (item.RevEsti / deptInfo[idx].ProfitBG * 100).ToString("F0") + "%" : "-";
            }
            idx++;
        }
        #endregion
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform210.js?20231027001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->

                    <div class="row TBborder mt-4" id="divMainProduct">
                        <%--標題--%>
                        <div class="col-10 Title bg-gray"><%= PageLangs.Get("eform207_Main_Product_Forecast", "主要產品預估") %></div>
                        <div class="col-2 Title bg-gray"><%= PageLangs.Get("eform207_Unit", "單位") %>: <%= currency %><%= PageLangs.Get("eform207_Thousand_dollar", "千元") %></div>
                        <%--年月--%>
                        <div class="col-6 Title bg-light-gray"><%= PageLangs.Get("eform207_Product_Name", "產品名") %></div>
                        <div class="col-6 Title bg-light-gray">
                            <div class="row">
                                <div class="col-12"><%=(leftMonth) %></div>
                                <div class="col-6"><%= PageLangs.Get("eform207_Revenue", "營收") %></div>
                                <div class="col-6"><%= PageLangs.Get("eform207_Profit", "毛利") %></div>
                            </div>
                        </div>
                        <%--格式--%>
                        <asp:Repeater ID="rptProduct" runat="server">
                            <ItemTemplate>
                                <%--產品清單--%>
                                <div class="col-3 Title bg-light-gray" name="<%#Eval("ProdGroup") %>"><%#Eval("ProdGroupName") %></div>
                                <div class="col-3 Title">
                                    <div class="row">
                                        <div class="col-12"><%= PageLangs.Get("eform207_Target", "目標") %></div>
                                        <div class="col-12"><%= PageLangs.Get("eform207_Last_forecast", "上次預估") %></div>
                                        <div class="col-12"><%= PageLangs.Get("eform207_This_forecast", "本次預估") %></div>
                                        <div class="col-12"><%= PageLangs.Get("eform207_Achievement_rate", "達成率") %></div>
                                    </div>
                                </div>
                                <div class="col-3 ContentB">
                                    <div class="row">
                                        <div class="col-12"><%#Convert.ToDecimal(Eval("LeftRevBG")).ToString("N0") %></div>
                                        <div class="col-12"><%#Eval("LeftRevLastesti") %></div>
                                        <div class="col-12"><%#Eval("LeftRevThisEsti") %></div>
                                        <div class="col-12"><%#Eval("LeftRevRate") %></div>
                                    </div>
                                </div>
                                <div class="col-3 ContentB">
                                    <div class="row">
                                        <div class="col-12"><%#Convert.ToDecimal(Eval("LeftGrossBG")).ToString("N0") %></div>
                                        <div class="col-12"><%#Eval("LeftGrossLastesti") %></div>
                                        <div class="col-12"><%#Eval("LeftGrossThisEsti") %></div>
                                        <div class="col-12"><%#Eval("LeftGrossRate") %></div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                    <div class="row TBborder mt-4" id="divDeptEsti">
                        <%--標題--%>
                        <div class="col-10 Title bg-gray"><%= PageLangs.Get("eform210_Dept_forecast","部門本月預估") %></div>
                        <div class="col-2 Title bg-gray"><%= PageLangs.Get("eform207_Unit", "單位") %>: <%= PageLangs.Get("eform207_Currency", currency) %><%= PageLangs.Get("eform207_Thousand_dollar", "千元") %></div>
                        <%--年月--%>
                        <div class="col-6 Title bg-light-gray">
                            <aspxform:XLabel ID="lblDeptName" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-6 Title bg-light-gray"><%=(leftMonth) %></div>
                        <%--部門營業費用--%>
                        <div class="col-3 Title bg-light-gray" name="DEPTCOST"><%= PageLangs.Get("eform207_Dept_expenses", "部門營業費用") %></div>
                        <div class="col-3 Title">
                            <div class="row">
                                <div class="col-12"><%= PageLangs.Get("eform207_Target", "目標") %></div>
                                <div class="col-12"><%= PageLangs.Get("eform207_Last_forecast", "上次預估") %></div>
                                <div class="col-12"><%= PageLangs.Get("eform207_This_forecast", "本次預估") %></div>
                                <div class="col-12"><%= PageLangs.Get("eform207_Use_rate_forecast", "預估使用率") %></div>
                            </div>
                        </div>
                        <div class="col-6 Title">
                            <div class="row">
                                <div class="col-12"><%=(targetLeftDeptCost) %></div>
                                <div class="col-12"><%=(lastestiLeftDeptCost) %></div>
                                <div class="col-12">
                                    <asp:Label ID="lblLeftDeptCostEsti" runat="server"></asp:Label>
                                </div>
                                <div class="col-12">
                                    <asp:Label ID="lblLeftCostRate" runat="server"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <%--部門營業收入--%>
                        <div class="col-3 Title bg-light-gray" name="DEPTREV"><%= PageLangs.Get("eform207_Dept_revenue", "部門營業收入") %></div>
                        <div class="col-3 Title">
                            <div class="row">
                                <div class="col-12"><%= PageLangs.Get("eform207_Target", "目標") %></div>
                                <div class="col-12"><%= PageLangs.Get("eform207_Last_forecast", "上次預估") %></div>
                                <div class="col-12"><%= PageLangs.Get("eform207_This_forecast", "本次預估") %></div>
                                <div class="col-12"><%= PageLangs.Get("eform207_Achievement_rate", "達成率") %></div>
                            </div>
                        </div>
                        <div class="col-6 Title">
                            <div class="row">
                                <div class="col-12"><span id="lblLeftRevBG"><%=(targetLeftDeptRev) %></span></div>
                                <div class="col-12"><%=(lastestiLeftDeptRev) %></div>
                                <div class="col-12">
                                    <asp:Label ID="lblLeftRevEsti" runat="server"></asp:Label>
                                </div>
                                <div class="col-12">
                                    <asp:Label ID="lblLeftRevRate" runat="server"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <%--部門營業利益--%>
                        <div class="col-3 Title bg-light-gray" name="DEPTPROFIT"><%= PageLangs.Get("eform207_Dept_profit", "部門營業利益") %></div>
                        <div class="col-3 Title">
                            <div class="row">
                                <div class="col-12"><%= PageLangs.Get("eform207_Target", "目標") %></div>
                                <div class="col-12"><%= PageLangs.Get("eform207_Last_forecast", "上次預估") %></div>
                                <div class="col-12"><%= PageLangs.Get("eform207_This_forecast", "本次預估") %></div>
                                <div class="col-12"><%= PageLangs.Get("eform207_Achievement_rate", "達成率") %></div>
                            </div>
                        </div>
                        <div class="col-6 Title">
                            <div class="row">
                                <div class="col-12"><span id="lblLeftProfitBG"><%=(targetLeftDeptProfit) %></span></div>
                                <div class="col-12"><%=(lastestiLeftDeptProfit) %></div>
                                <div class="col-12">
                                    <asp:Label ID="lblLeftProfitEsti" runat="server"></asp:Label>
                                </div>
                                <div class="col-12">
                                    <asp:Label ID="lblLeftProfitRate" runat="server"></asp:Label>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder mt-4" id="divRemark" style="margin-bottom: 1rem;">
                        <div class="col-2 Title bg-light-gray">
                            <%= PageLangs.Get("eform210_label_Remark","說明欄") %>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblRemark" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div style="display: none;">
                        <input id="mainitemCount" runat="server" />
                        <aspxform:XTextBox ID="txtYear" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtMonth" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtCocode" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtDeptNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtDeptName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtLeaderNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtLeaderName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        <table id="tableD1" runat="server" class="w-100">
                            <tbody>
                                <tr>
                                    <th style="background: #f6f6f6;">#</th>
                                    <th style="background: #f6f6f6;">產品</th>
                                    <th style="background: #f6f6f6;">產品名稱</th>
                                    <th style="background: #f6f6f6;">年份</th>
                                    <th style="background: #f6f6f6;">月份</th>
                                    <th style="background: #f6f6f6;">預估營收</th>
                                    <th style="background: #f6f6f6;">預估毛利</th>
                                </tr>
                                <tr>
                                    <td>
                                        <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtProductNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtProductName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtYear_D" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtMonth_D" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtRevEsti" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtGrossEsti" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
            }

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return doTransaction(data);
            }

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
            });
            Common = {
                FormTitle: '<%= PageLangs.Get("eform210_FormName", "當月業績預估表單") %>'
            };
        </script>
    </form>
</body>
</html>
