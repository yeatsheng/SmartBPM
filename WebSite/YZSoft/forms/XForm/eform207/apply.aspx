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
        var masterTable = "FRM207";
        var d1Table = "FRM207_D1";
        var srv = new FRM207Service(_dbSrv);

        uceFormHeader.FormName = PageLangs.Get("eform207_FormName", "業績預估表單");

        txtYear.XDataBind = txtYear.GetBPMBindingString(masterTable);
        txtMonth.XDataBind = txtMonth.GetBPMBindingString(masterTable);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);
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
    protected void PageInit(FRM207Service srv)
    {
        var formData = GetFormData<Form207Data>();
        var idx = 0;

        var nowYear = Convert.ToInt16(formData.FRM207.Year);
        var nowMonth = Convert.ToInt16(formData.FRM207.Month).ToString("00");
        var nowDT = Convert.ToDateTime(nowYear + "/" + nowMonth + "/01");
        txtYear.Text = nowYear.ToString("0000");
        txtMonth.Text = nowMonth;
        leftMonth = srv.GetMonthFormatByLanguage(nowDT.AddMonths(1), LoginUser.Language);
        middleMonth = srv.GetMonthFormatByLanguage(nowDT.AddMonths(2), LoginUser.Language);
        rightMonth = srv.GetMonthFormatByLanguage(nowDT.AddMonths(3), LoginUser.Language);
        var yms = new List<string> { nowDT.AddMonths(1).ToString("yyyyMM"), nowDT.AddMonths(2).ToString("yyyyMM"), nowDT.AddMonths(3).ToString("yyyyMM") };

        var cocode = formData.FRM207.CoCode;
        var deptno = formData.FRM207.DeptNo;
        var deptname = formData.FRM207.DeptName;
        
        currency = srv.GetCurrencyByCocode(cocode, LoginUser.Language);

        System.Data.DataTable dt = srv.GetMainItemByDept(cocode, yms, deptno, deptname);
        var lastestis = srv.GetLastEstimate(cocode, deptno, yms);

        dt = srv.AppendLastEstimate(dt, lastestis);
        dt = srv.AppendThisEstimate(dt, formData);
        dt = srv.FormateDataTable(dt);

        rptProduct.DataSource = dt;
        rptProduct.DataBind();

        mainitemCount.Value = (dt.Rows.Count * 3 + 9).ToString();

        //部門營業費用/收入/利益 目標
        var deptInfo = srv.GetDeptBudgetInfo(cocode, yms, deptno).ToList();

        targetLeftDeptCost = deptInfo[0].ExpBudget.ToString("N0");
        targetLeftDeptRev = deptInfo[0].RevBG.ToString("N0");
        targetLeftDeptProfit = deptInfo[0].ProfitBG.ToString("N0");

        targetMiddleDeptCost = deptInfo[1].ExpBudget.ToString("N0");
        targetMiddleDeptRev = deptInfo[1].RevBG.ToString("N0");
        targetMiddleDeptProfit = deptInfo[1].ProfitBG.ToString("N0");

        targetRightDeptCost = deptInfo[2].ExpBudget.ToString("N0");
        targetRightDeptRev = deptInfo[2].RevBG.ToString("N0");
        targetRightDeptProfit = deptInfo[2].ProfitBG.ToString("N0");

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

                if (idx == 1)
                {
                    lastestiMiddleDeptCost = item.RevEsti.ToString("N0");
                }
                if (idx == 2)
                {
                    lastestiRightDeptCost = item.RevEsti.ToString("N0");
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
                if (idx == 1)
                {
                    lastestiMiddleDeptRev = item.RevEsti.ToString("N0");
                }
                if (idx == 2)
                {
                    lastestiRightDeptRev = item.RevEsti.ToString("N0");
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
                if (idx == 1)
                {
                    lastestiMiddleDeptProfit = item.RevEsti.ToString("N0");
                }
                if (idx == 2)
                {
                    lastestiRightDeptProfit = item.RevEsti.ToString("N0");
                }
                idx++;
            }
            #endregion
        }

        //若表單有資料應是退件
        if (formData.FRM207_D1.Count > 0)
        {
            #region 填入部門營業費用/營業收入/營業利益之預估值
            idx = 0;
            foreach (var item in formData.FRM207_D1.Where(w => w.ProductNo == "DEPTCOST").OrderBy(o => o.Year_D).ThenBy(o => o.Month_D))
            {
                if (idx == 0)
                {
                    txtLeftDeptCostEsti.Value = item.RevEsti.ToString("N0");
                    lblLeftCostRate.Text = item.RevEsti > 0 && deptInfo[idx].ExpBudget > 0 ? (item.RevEsti / deptInfo[idx].ExpBudget * 100).ToString("F0") + "%" : "-";
                }

                if (idx == 1)
                {
                    txtMiddleDeptCostEsti.Value = item.RevEsti.ToString("N0");
                    lblMiddleCostRate.Text = item.RevEsti > 0 && deptInfo[idx].ExpBudget > 0 ? (item.RevEsti / deptInfo[idx].ExpBudget * 100).ToString("F0") + "%" : "-";
                }
                if (idx == 2)
                {
                    txtRightDeptCostEsti.Value = item.RevEsti.ToString("N0");
                    lblRightCostRate.Text = item.RevEsti > 0 && deptInfo[idx].ExpBudget > 0 ? (item.RevEsti / deptInfo[idx].ExpBudget * 100).ToString("F0") + "%" : "-";
                }
                idx++;
            }
            idx = 0;
            foreach (var item in formData.FRM207_D1.Where(w => w.ProductNo == "DEPTREV").OrderBy(o => o.Year_D).ThenBy(o => o.Month_D))
            {
                if (idx == 0)
                {
                    lblLeftRevEsti.Text = item.RevEsti.ToString("N0");
                    lblLeftRevRate.Text = item.RevEsti > 0 && deptInfo[idx].RevBG > 0 ? (item.RevEsti / deptInfo[idx].RevBG * 100).ToString("F0") + "%" : "-";
                }
                if (idx == 1)
                {
                    lblMiddleRevEsti.Text = item.RevEsti.ToString("N0");
                    lblMiddleRevRate.Text = item.RevEsti > 0 && deptInfo[idx].RevBG > 0 ? (item.RevEsti / deptInfo[idx].RevBG * 100).ToString("F0") + "%" : "-";
                }
                if (idx == 2)
                {
                    lblRightRevEsti.Text = item.RevEsti.ToString("N0");
                    lblRightRevRate.Text = item.RevEsti > 0 && deptInfo[idx].RevBG > 0 ? (item.RevEsti / deptInfo[idx].RevBG * 100).ToString("F0") + "%" : "-";
                }
                idx++;
            }
            idx = 0;
            foreach (var item in formData.FRM207_D1.Where(w => w.ProductNo == "DEPTPROFIT").OrderBy(o => o.Year_D).ThenBy(o => o.Month_D))
            {
                if (idx == 0)
                {
                    lblLeftProfitEsti.Text = item.RevEsti.ToString("N0");
                    lblLeftProfitRate.Text = item.RevEsti > 0 && deptInfo[idx].ProfitBG > 0 ? (item.RevEsti / deptInfo[idx].ProfitBG * 100).ToString("F0") + "%" : "-";
                }
                if (idx == 1)
                {
                    lblMiddleProfitEsti.Text = item.RevEsti.ToString("N0");
                    lblMiddleProfitRate.Text = item.RevEsti > 0 && deptInfo[idx].ProfitBG > 0 ? (item.RevEsti / deptInfo[idx].ProfitBG * 100).ToString("F0") + "%" : "-";
                }
                if (idx == 2)
                {
                    lblRightProfitEsti.Text = item.RevEsti.ToString("N0");
                    lblRightProfitRate.Text = item.RevEsti > 0 && deptInfo[idx].ProfitBG > 0 ? (item.RevEsti / deptInfo[idx].ProfitBG * 100).ToString("F0") + "%" : "-";
                }
                idx++;
            }
            #endregion
        }
        else if (lastestis.Any())
        {
            #region 本次預估預設填入上次預估
            idx = 0;
            foreach (var item in lastestis.Where(w => w.ProductNo == "DEPTCOST").OrderBy(o => o.Year).ThenBy(o => o.Month))
            {
                if (idx == 0)
                {
                    txtLeftDeptCostEsti.Value = item.RevEsti.ToString();
                    lblLeftCostRate.Text = Convert.ToDecimal(targetLeftDeptCost) > 0 && item.RevEsti > 0 ? (item.RevEsti / Convert.ToDecimal(targetLeftDeptCost) * 100).ToString("F0") + "%" : "-";
                }

                if (idx == 1)
                {
                    txtMiddleDeptCostEsti.Value = item.RevEsti.ToString();
                    lblMiddleCostRate.Text = Convert.ToDecimal(targetMiddleDeptCost) > 0 && item.RevEsti > 0 ? (item.RevEsti / Convert.ToDecimal(targetMiddleDeptCost) * 100).ToString("F0") + "%" : "-";

                }
                if (idx == 2)
                {
                    txtRightDeptCostEsti.Value = item.RevEsti.ToString();
                    lblRightCostRate.Text = Convert.ToDecimal(targetRightDeptCost) > 0 && item.RevEsti > 0 ? (item.RevEsti / Convert.ToDecimal(targetRightDeptCost) * 100).ToString("F0") + "%" : "-";
                }
                idx++;
            }
            idx = 0;
            foreach (var item in lastestis.Where(w => w.ProductNo == "DEPTREV").OrderBy(o => o.Year).ThenBy(o => o.Month))
            {
                if (idx == 0)
                {
                    lblLeftRevEsti.Text = lastestiLeftDeptRev;
                    lblLeftRevRate.Text = Convert.ToDecimal(targetLeftDeptRev) > 0 && item.RevEsti > 0 ? (item.RevEsti / Convert.ToDecimal(targetLeftDeptRev) * 100).ToString("F0") + "%" : "-";
                }

                if (idx == 1)
                {
                    lblMiddleRevEsti.Text = lastestiMiddleDeptRev;
                    lblMiddleRevRate.Text = Convert.ToDecimal(targetMiddleDeptRev) > 0 && item.RevEsti > 0 ? (item.RevEsti / Convert.ToDecimal(targetMiddleDeptRev) * 100).ToString("F0") + "%" : "-";

                }
                if (idx == 2)
                {
                    lblRightRevEsti.Text = lastestiRightDeptRev;
                    lblRightRevRate.Text = Convert.ToDecimal(targetRightDeptRev) > 0 && item.RevEsti > 0 ? (item.RevEsti / Convert.ToDecimal(targetRightDeptRev) * 100).ToString("F0") + "%" : "-";
                }
                idx++;
            }
            idx = 0;
            foreach (var item in lastestis.Where(w => w.ProductNo == "DEPTPROFIT").OrderBy(o => o.Year).ThenBy(o => o.Month))
            {
                if (idx == 0)
                {
                    lblLeftProfitEsti.Text = lastestiLeftDeptProfit;
                    lblLeftProfitRate.Text = Convert.ToDecimal(targetLeftDeptProfit) > 0 && item.RevEsti > 0 ? (item.RevEsti / Convert.ToDecimal(targetLeftDeptProfit) * 100).ToString("F0") + "%" : "-";
                }

                if (idx == 1)
                {
                    lblMiddleProfitEsti.Text = lastestiMiddleDeptProfit;
                    lblMiddleProfitRate.Text = Convert.ToDecimal(targetMiddleDeptProfit) > 0 && item.RevEsti > 0 ? (item.RevEsti / Convert.ToDecimal(targetMiddleDeptProfit) * 100).ToString("F0") + "%" : "-";

                }
                if (idx == 2)
                {
                    lblRightProfitEsti.Text = lastestiRightDeptProfit;
                    lblRightProfitRate.Text = Convert.ToDecimal(targetRightDeptProfit) > 0 && item.RevEsti > 0 ? (item.RevEsti / Convert.ToDecimal(targetRightDeptProfit) * 100).ToString("F0") + "%" : "-";
                }
                idx++;
            }
            #endregion
        }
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
    <script src="../../scripts/eForm/eform207.js?20231027001"></script>
    <script src="../../scripts/numeral.min.js"></script>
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

                    <div class="row TBborder mt-4" id="divMainProduct">
                        <%--標題--%>
                        <div class="col-10 Title bg-gray"><%= PageLangs.Get("eform207_Main_Product_Forecast", "主要產品預估") %></div>
                        <div class="col-2 Title bg-gray"><%= PageLangs.Get("eform207_Unit", "單位") %>: <%= currency %><%= PageLangs.Get("eform207_Thousand_dollar", "千元") %></div>
                        <%--年月--%>
                        <div class="col-6 Title bg-light-gray"><%= PageLangs.Get("eform207_Product_Name", "產品名") %></div>
                        <div class="col-2 Title bg-light-gray">
                            <div class="row">
                                <div class="col-12"><%=(leftMonth) %></div>
                                <div class="col-6"><%= PageLangs.Get("eform207_Revenue", "營收") %></div>
                                <div class="col-6"><%= PageLangs.Get("eform207_Profit", "毛利") %></div>
                            </div>
                        </div>
                        <div class="col-2 Title bg-light-gray">
                            <div class="row">
                                <div class="col-12"><%=(middleMonth) %></div>
                                <div class="col-6"><%= PageLangs.Get("eform207_Revenue", "營收") %></div>
                                <div class="col-6"><%= PageLangs.Get("eform207_Profit", "毛利") %></div>
                            </div>
                        </div>
                        <div class="col-2 Title bg-light-gray">
                            <div class="row">
                                <div class="col-12"><%=(rightMonth) %></div>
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
                                <div class="col-1 ContentB">
                                    <div class="row">
                                        <div class="col-12"><%#Convert.ToDecimal(Eval("LeftRevBG")).ToString("N0") %></div>
                                        <div class="col-12"><%#Eval("LeftRevLastesti") %></div>
                                        <div class="col-12">
                                            <input id="txtLeftRevEsti" name="leftRevEsti" onkeyup="MainitemChange(this);" class="w-75" value="<%#Eval("LeftRevThisEsti") != "-" ? Eval("LeftRevThisEsti").ToString().Replace(",", "") : "" %>" />
                                            <span class="font-red">*</span>
                                        </div>
                                        <div class="col-12"><span><%#Eval("LeftRevRate") %></span></div>
                                    </div>
                                </div>
                                <div class="col-1 ContentB">
                                    <div class="row">
                                        <div class="col-12"><%#Convert.ToDecimal(Eval("LeftGrossBG")).ToString("N0") %></div>
                                        <div class="col-12"><%#Eval("LeftGrossLastesti") %></div>
                                        <div class="col-12">
                                            <input id="txtLeftGrossEsti" name="leftGrossEsti" onkeyup="MainitemChange(this);" class="w-75" value="<%#Eval("LeftGrossThisEsti") != "-" ? Eval("LeftGrossThisEsti").ToString().Replace(",", "") : ""%>" />
                                            <span class="font-red">*</span>
                                        </div>
                                        <div class="col-12"><span><%#Eval("LeftGrossRate") %></span></div>
                                    </div>
                                </div>
                                <div class="col-1 ContentB">
                                    <div class="row">
                                        <div class="col-12"><%#Convert.ToDecimal(Eval("MiddleRevBG")).ToString("N0") %></div>
                                        <div class="col-12"><%#Eval("MiddleRevLastesti") %></div>
                                        <div class="col-12">
                                            <input id="txtMiddleRevEsti" name="middleRevEsti" onkeyup="MainitemChange(this);" class="w-75" value="<%#Eval("MiddleRevThisEsti") != "-" ? Eval("MiddleRevThisEsti").ToString().Replace(",", "") : "" %>" />
                                            <span class="font-red">*</span>
                                        </div>
                                        <div class="col-12"><span><%#Eval("MiddleRevRate") %></span></div>
                                    </div>
                                </div>
                                <div class="col-1 ContentB">
                                    <div class="row">
                                        <div class="col-12"><%#Convert.ToDecimal(Eval("MiddleGrossBG")).ToString("N0") %></div>
                                        <div class="col-12"><%#Eval("MiddleGrossLastesti") %></div>
                                        <div class="col-12">
                                            <input id="txtMiddleGrossEsti" name="middleGrossEsti" onkeyup="MainitemChange(this);" class="w-75" value="<%#Eval("MiddleGrossThisEsti") != "-" ? Eval("MiddleGrossThisEsti").ToString().Replace(",", "") : "" %>" />
                                            <span class="font-red">*</span>
                                        </div>
                                        <div class="col-12"><span><%#Eval("MiddleGrossRate") %></span></div>
                                    </div>
                                </div>
                                <div class="col-1 ContentB">
                                    <div class="row">
                                        <div class="col-12"><%#Convert.ToDecimal(Eval("RightRevBG")).ToString("N0") %></div>
                                        <div class="col-12"><%#Eval("RightRevLastesti") %></div>
                                        <div class="col-12">
                                            <input id="txtRightRevEsti" name="rightRevEsti" onkeyup="MainitemChange(this);" class="w-75" value="<%#Eval("RightRevThisEsti") != "-" ? Eval("RightRevThisEsti").ToString().Replace(",", "") : "" %>" />
                                            <span class="font-red">*</span>
                                        </div>
                                        <div class="col-12"><span><%#Eval("RightRevRate") %></span></div>
                                    </div>
                                </div>
                                <div class="col-1 ContentB">
                                    <div class="row">
                                        <div class="col-12"><%#Convert.ToDecimal(Eval("RightGrossBG")).ToString("N0") %></div>
                                        <div class="col-12"><%#Eval("RightGrossLastesti") %></div>
                                        <div class="col-12">
                                            <input id="txtRightGrossEsti" name="rightGrossEsti" onkeyup="MainitemChange(this);" class="w-75" value="<%#Eval("RightGrossThisEsti") != "-" ? Eval("RightGrossThisEsti").ToString().Replace(",", "") : "" %>" />
                                            <span class="font-red">*</span>
                                        </div>
                                        <div class="col-12"><span><%#Eval("RightGrossRate") %></span></div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                    <div class="row TBborder mt-4" id="divDeptEsti">
                        <%--標題--%>
                        <div class="col-10 Title bg-gray"><%= PageLangs.Get("eform207_DeptEstimate","部門下三個月預估") %></div>
                        <div class="col-2 Title bg-gray"><%= PageLangs.Get("eform207_Unit", "單位") %>: <%= PageLangs.Get("eform207_Currency", currency) %><%= PageLangs.Get("eform207_Thousand_dollar", "千元") %></div>
                        <%--年月--%>                        
                        <div class="col-6 Title bg-light-gray">
                            <aspxform:XLabel ID="lblDeptName" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-light-gray"><%=(leftMonth) %></div>
                        <div class="col-2 Title bg-light-gray"><%=(middleMonth) %></div>
                        <div class="col-2 Title bg-light-gray"><%=(rightMonth) %></div>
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
                        <div class="col-2 ContentB">
                            <div class="row">
                                <div class="col-12"><%=(targetLeftDeptCost) %></div>
                                <div class="col-12"><%=(lastestiLeftDeptCost) %></div>
                                <div class="col-12">
                                    <input id="txtLeftDeptCostEsti" runat="server" onkeyup="MainitemChange(this);" class="w-50" />
                                    <span class="font-red">*</span>
                                </div>
                                <div class="col-12">
                                    <aspxform:XLabel ID="lblLeftCostRate" runat="server" Text="-"></aspxform:XLabel>
                                </div>
                            </div>
                        </div>
                        <div class="col-2 ContentB">
                            <div class="row">
                                <div class="col-12"><%=(targetMiddleDeptCost) %></div>
                                <div class="col-12"><%=(lastestiMiddleDeptCost) %></div>
                                <div class="col-12">
                                    <input id="txtMiddleDeptCostEsti" runat="server" onkeyup="MainitemChange(this);" class="w-50" />
                                    <span class="font-red">*</span>
                                </div>
                                <div class="col-12">
                                    <aspxform:XLabel ID="lblMiddleCostRate" runat="server" Text="-"></aspxform:XLabel>
                                </div>
                            </div>
                        </div>
                        <div class="col-2 ContentB">
                            <div class="row">
                                <div class="col-12"><%=(targetRightDeptCost) %></div>
                                <div class="col-12"><%=(lastestiRightDeptCost) %></div>
                                <div class="col-12">
                                    <input id="txtRightDeptCostEsti" runat="server" onkeyup="MainitemChange(this);" class="w-50" />
                                    <span class="font-red">*</span>
                                </div>
                                <div class="col-12">
                                    <aspxform:XLabel ID="lblRightCostRate" runat="server" Text="-"></aspxform:XLabel>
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
                        <div class="col-2 Title">
                            <div class="row">
                                <div class="col-12"><span id="lblLeftRevBG"><%=(targetLeftDeptRev) %></span></div>
                                <div class="col-12"><%=(lastestiLeftDeptRev) %></div>
                                <div class="col-12">
                                    <asp:Label ID="lblLeftRevEsti" runat="server" Text="-"></asp:Label>
                                </div>
                                <div class="col-12">
                                    <asp:Label ID="lblLeftRevRate" runat="server" Text="-"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="col-2 Title">
                            <div class="row">
                                <div class="col-12"><span id="lblMiddleRevBG"><%=(targetMiddleDeptRev) %></span></div>
                                <div class="col-12"><%=(lastestiMiddleDeptRev) %></div>
                                <div class="col-12">
                                    <asp:Label ID="lblMiddleRevEsti" runat="server" Text="-"></asp:Label>
                                </div>
                                <div class="col-12">
                                    <asp:Label ID="lblMiddleRevRate" runat="server" Text="-"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="col-2 Title">
                            <div class="row">
                                <div class="col-12"><span id="lblRightRevBG"><%=(targetRightDeptRev) %></span></div>
                                <div class="col-12"><%=(lastestiRightDeptRev) %></div>
                                <div class="col-12">
                                    <asp:Label ID="lblRightRevEsti" runat="server" Text="-"></asp:Label>
                                </div>
                                <div class="col-12">
                                    <asp:Label ID="lblRightRevRate" runat="server" Text="-"></asp:Label>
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
                        <div class="col-2 Title">
                            <div class="row">
                                <div class="col-12"><span id="lblLeftProfitBG"><%=(targetLeftDeptProfit) %></span></div>
                                <div class="col-12"><%=(lastestiLeftDeptProfit) %></div>
                                <div class="col-12">
                                    <asp:Label ID="lblLeftProfitEsti" runat="server" Text="-"></asp:Label>
                                </div>
                                <div class="col-12">
                                    <asp:Label ID="lblLeftProfitRate" runat="server" Text="-"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="col-2 Title">
                            <div class="row">
                                <div class="col-12"><span id="lblMiddleProfitBG"><%=(targetMiddleDeptProfit) %></span></div>
                                <div class="col-12"><%=(lastestiMiddleDeptProfit) %></div>
                                <div class="col-12">
                                    <asp:Label ID="lblMiddleProfitEsti" runat="server" Text="-"></asp:Label>
                                </div>
                                <div class="col-12">
                                    <asp:Label ID="lblMiddleProfitRate" runat="server" Text="-"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <div class="col-2 Title">
                            <div class="row">
                                <div class="col-12"><span id="lblRightProfitBG"><%=(targetRightDeptProfit) %></span></div>
                                <div class="col-12"><%=(lastestiRightDeptProfit) %></div>
                                <div class="col-12">
                                    <asp:Label ID="lblRightProfitEsti" runat="server" Text="-"></asp:Label>
                                </div>
                                <div class="col-12">
                                    <asp:Label ID="lblRightProfitRate" runat="server" Text="-"></asp:Label>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder mt-4" id="divRemark" style="margin-bottom: 1rem;">
                        <div class="col-2 Title bg-light-gray">
                            <%= PageLangs.Get("eform207_Remark", "說明欄") %>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRemark" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine"></aspxform:XTextBox>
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
            $(document).ready(function () {
                validateMsg = {
                    mainitem_empty_msg: '<%= PageLangs.Get("eform207_validate_mainitem","主要產品預估資訊有未填欄位") %>',
                    deptinfo_empty_msg: '<%= PageLangs.Get("eform207_validate_deptinfo","部門預估資訊有未填欄位") %>',
                };

                TOPCO.FnBeforeDraft = function (data) {
                    //暫存前事件
                }

                TOPCO.FnBeforeSubmit = function (data) {
                    //送件前事件
                    return applyDoTransaction(data);
                }
            });

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                var grid = agent.findGridFromTableName('', 'FRM207_D1');
                var $count = $('#mainitemCount').val();
                var domCount = grid.getBlockCountDom();

                if ($count != domCount) {
                    for (var i = 0; i < parseInt($count) - 1; i++) {
                        grid.appendBlock(0);
                    }
                }
                fillD1Table();
                fillD1TableByDeptInfo();
            });
            Common = {
                FormTitle: '<%= PageLangs.Get("eform207_FormName", "業績預估表單") %>'
            };
        </script>
    </form>
</body>
</html>
