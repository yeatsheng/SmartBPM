<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        //divSbu.Visible = false;
        var masterTable = "FRM071";
        var d1Table = "FRM071_D1";
        var srv = new FRM071Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform071_FormName", "週行程表/週計畫表");

        if (Request["did"] != null)
        {
            hidIsTemp.Value = "Y";
            //一般人標題欄位
            lblYear.XDataBind = lblYear.GetBPMBindingString(masterTable);
            lblWeekNumber.XDataBind = lblWeekNumber.GetBPMBindingString(masterTable);
            lblWeekStartDate.XDataBind = lblWeekStartDate.GetBPMBindingString(masterTable);
            lblWeekEndDate.XDataBind = lblWeekEndDate.GetBPMBindingString(masterTable);
            lblDate1.XDataBind = lblDate1.GetBPMBindingString(masterTable);
            lblDate2.XDataBind = lblDate2.GetBPMBindingString(masterTable);
            lblDate3.XDataBind = lblDate3.GetBPMBindingString(masterTable);
            lblDate4.XDataBind = lblDate4.GetBPMBindingString(masterTable);
            lblDate5.XDataBind = lblDate5.GetBPMBindingString(masterTable);
            lblDate6.XDataBind = lblDate6.GetBPMBindingString(masterTable);
            lblDate7.XDataBind = lblDate7.GetBPMBindingString(masterTable);

            //業務標題欄位   
            lblYear1.XDataBind = lblYear.GetBPMBindingString(masterTable);
            lblWeekNumber1.XDataBind = lblWeekNumber.GetBPMBindingString(masterTable);
            lblWeekStartDate1.XDataBind = lblWeekStartDate.GetBPMBindingString(masterTable);
            lblWeekEndDate1.XDataBind = lblWeekEndDate.GetBPMBindingString(masterTable);
            lblSbuDate1.XDataBind = lblDate1.GetBPMBindingString(masterTable);
            lblSbuDate2.XDataBind = lblDate2.GetBPMBindingString(masterTable);
            lblSbuDate3.XDataBind = lblDate3.GetBPMBindingString(masterTable);
            lblSbuDate4.XDataBind = lblDate4.GetBPMBindingString(masterTable);
            lblSbuDate5.XDataBind = lblDate5.GetBPMBindingString(masterTable);
            lblSbuDate6.XDataBind = lblDate6.GetBPMBindingString(masterTable);
            lblSbuDate7.XDataBind = lblDate7.GetBPMBindingString(masterTable);
        }

        //一般人內容欄位
        //txtJobTopic.XDataBind = txtJobTopic.GetBPMBindingString(d1Table);
        //txtJobScript.XDataBind = txtJobScript.GetBPMBindingString(d1Table);
        //txtSun.XDataBind = txtSun.GetBPMBindingString(d1Table);
        //txtMon.XDataBind = txtMon.GetBPMBindingString(d1Table);
        //txtTues.XDataBind = txtTues.GetBPMBindingString(d1Table);
        //txtWed.XDataBind = txtWed.GetBPMBindingString(d1Table);
        //txtThur.XDataBind = txtThur.GetBPMBindingString(d1Table);
        //txtFri.XDataBind = txtFri.GetBPMBindingString(d1Table);
        //txtSat.XDataBind = txtSat.GetBPMBindingString(d1Table);

        //業務內容欄位       
        txtDate1_M_Desc.XDataBind = txtDate1_M_Desc.GetBPMBindingString(masterTable);
        txtDate1_A_Desc.XDataBind = txtDate1_A_Desc.GetBPMBindingString(masterTable);
        txtDate2_M_Desc.XDataBind = txtDate2_M_Desc.GetBPMBindingString(masterTable);
        txtDate2_A_Desc.XDataBind = txtDate2_A_Desc.GetBPMBindingString(masterTable);
        txtDate3_M_Desc.XDataBind = txtDate3_M_Desc.GetBPMBindingString(masterTable);
        txtDate3_A_Desc.XDataBind = txtDate3_A_Desc.GetBPMBindingString(masterTable);
        txtDate4_M_Desc.XDataBind = txtDate4_M_Desc.GetBPMBindingString(masterTable);
        txtDate4_A_Desc.XDataBind = txtDate4_A_Desc.GetBPMBindingString(masterTable);
        txtDate5_M_Desc.XDataBind = txtDate5_M_Desc.GetBPMBindingString(masterTable);
        txtDate5_A_Desc.XDataBind = txtDate5_A_Desc.GetBPMBindingString(masterTable);
        txtDate6_M_Desc.XDataBind = txtDate6_M_Desc.GetBPMBindingString(masterTable);
        txtDate6_A_Desc.XDataBind = txtDate6_A_Desc.GetBPMBindingString(masterTable);
        txtDate7_M_Desc.XDataBind = txtDate7_M_Desc.GetBPMBindingString(masterTable);
        txtDate7_A_Desc.XDataBind = txtDate7_A_Desc.GetBPMBindingString(masterTable);
        txtImportant.XDataBind = txtImportant.GetBPMBindingString(masterTable);

        //共有欄位
        txtReviewJob.XDataBind = txtReviewJob.GetBPMBindingString(masterTable);
        txtNextWeekJob.XDataBind = txtNextWeekJob.GetBPMBindingString(masterTable);
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform071_FormName", "週行程表/週計畫表")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform071.js"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="false"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <div id="divNormal" runat="server">
                        <aspxform:XButton OnClientClick="AddRow()" runat="server" Text="新增" CssClass="mt-4" />
                        <div class="row TBborder mt-4">
                            <div class="col-4 Title bg-gray">
                                <aspxform:XLabel ID="lblYear" runat="server"></aspxform:XLabel>
                                年 第
                                <aspxform:XLabel ID="lblWeekNumber" runat="server"></aspxform:XLabel>
                                週 (
                                <aspxform:XLabel ID="lblWeekStartDate" runat="server"></aspxform:XLabel>
                                ~
                                <aspxform:XLabel ID="lblWeekEndDate" runat="server"></aspxform:XLabel>
                                )
                            </div>
                            <div class="col-1 Title bg-gray">
                                <aspxform:XLabel ID="lblDate1" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-1 Title bg-gray">
                                <aspxform:XLabel ID="lblDate2" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-1 Title bg-gray">
                                <aspxform:XLabel ID="lblDate3" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-1 Title bg-gray">
                                <aspxform:XLabel ID="lblDate4" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-1 Title bg-gray">
                                <aspxform:XLabel ID="lblDate5" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-1 Title bg-gray">
                                <aspxform:XLabel ID="lblDate6" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-1 Title bg-gray">
                                <aspxform:XLabel ID="lblDate7" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-1 Title bg-gray">
                                累計
                            </div>
                        </div>
                        <div class="row TBborder border-top-0">
                            <div class="col-1 Title bg-gray">
                                項次
                            </div>
                            <div class="col-1 Title bg-gray">
                                主題
                            </div>
                            <div class="col-2 Title bg-gray">
                                內容說明
                            </div>
                            <div class="col-1 Title bg-gray">
                                (日)
                            </div>
                            <div class="col-1 Title bg-gray">
                                (一)
                            </div>
                            <div class="col-1 Title bg-gray">
                                (二)
                            </div>
                            <div class="col-1 Title bg-gray">
                                (三)
                            </div>
                            <div class="col-1 Title bg-gray">
                                (四)
                            </div>
                            <div class="col-1 Title bg-gray">
                                (五)
                            </div>
                            <div class="col-1 Title bg-gray">
                                (六)
                            </div>
                            <div class="col-1 Title bg-gray">
                                時數
                            </div>
                        </div>                       
                        <table class="mt-2" xdatasource="DataSource:BPMFORMDBConnString;TableName:FRM071_D1" dynamicarea="0,1">
                            <tbody>
                                <tr style="height:50px;">
                                    <td>
                                        <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtJobTopic" runat="server" CssClass="w-75" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.JobTopic"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtJobScript" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.JobScript"></aspxform:XTextBox>
                                    </td>
                                    <td style="width: 8.3%;">
                                        <aspxform:XTextBox ID="txtSun" runat="server" CssClass="w-75" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Sun"></aspxform:XTextBox>
                                    </td>
                                    <td style="width: 8.3%;">
                                        <aspxform:XTextBox ID="txtMon" runat="server" CssClass="w-75" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Mon"></aspxform:XTextBox>
                                    </td>
                                    <td style="width: 8.3%;">
                                        <aspxform:XTextBox ID="txtTues" runat="server" CssClass="w-75" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Tues"></aspxform:XTextBox>
                                    </td>
                                    <td style="width: 8.3%;">
                                        <aspxform:XTextBox ID="txtWed" runat="server" CssClass="w-75" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Wed"></aspxform:XTextBox>
                                    </td>
                                    <td style="width: 8.3%;">
                                        <aspxform:XTextBox ID="txtThur" runat="server" CssClass="w-75" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Thur"></aspxform:XTextBox>
                                    </td>
                                    <td style="width: 8.3%;">
                                        <aspxform:XTextBox ID="txtFri" runat="server" CssClass="w-75" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Fri"></aspxform:XTextBox>
                                    </td>
                                    <td style="width: 8.3%;">
                                        <aspxform:XTextBox ID="txtSat" runat="server" CssClass="w-75" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Sat"></aspxform:XTextBox>
                                    </td>
                                    <td style="width: 8.3%;" class="table-danger">
                                        <aspxform:XTextBox ID="txtTotal" runat="server" CssClass="w-75 bg-white" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Total" 
                                            Express="BPMFORMDBConnString:FRM071_D1.Sun+BPMFORMDBConnString:FRM071_D1.Mon+BPMFORMDBConnString:FRM071_D1.Tues+BPMFORMDBConnString:FRM071_D1.Wed+BPMFORMDBConnString:FRM071_D1.Thur+BPMFORMDBConnString:FRM071_D1.Fri+BPMFORMDBConnString:FRM071_D1.Sat"></aspxform:XTextBox>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                                <tr class="table-warning">
                                    <td colspan="3">合計時數</td>
                                    <td style="width: 8.3%;">
                                        <aspxform:XTextBox ID="txtSumSun" runat="server" CssClass="w-75 bg-white" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Sun)"></aspxform:XTextBox>
                                    </td>
                                    <td style="width: 8.3%;">
                                        <aspxform:XTextBox ID="txtSumMon" runat="server" CssClass="w-75 bg-white" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Mon)"></aspxform:XTextBox>
                                    </td>
                                    <td style="width: 8.3%;">
                                        <aspxform:XTextBox ID="txtSumTues" runat="server" CssClass="w-75 bg-white" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Tues)"></aspxform:XTextBox>
                                    </td>
                                    <td style="width: 8.3%;">
                                        <aspxform:XTextBox ID="txtSumWed" runat="server" CssClass="w-75 bg-white" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Wed)"></aspxform:XTextBox>
                                    </td>
                                    <td style="width: 8.3%;">
                                        <aspxform:XTextBox ID="txtSumThur" runat="server" CssClass="w-75 bg-white" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Thur)"></aspxform:XTextBox>
                                    </td>
                                    <td style="width: 8.3%;">
                                        <aspxform:XTextBox ID="txtSumFri" runat="server" CssClass="w-75 bg-white" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Fri)"></aspxform:XTextBox>
                                    </td>
                                    <td style="width: 8.3%;">
                                        <aspxform:XTextBox ID="txtSumSat" runat="server" CssClass="w-75 bg-white" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Sat)"></aspxform:XTextBox>
                                    </td>
                                    <td style="width: 8.3%;">
                                        <aspxform:XTextBox ID="txtSumTotal" runat="server" CssClass="w-75 bg-white" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Total)"></aspxform:XTextBox>
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                    <div id="divSbu" runat="server">
                        <div class="row TBborder mt-4">
                            <div class="col-12 Title bg-gray">
                                <aspxform:XLabel ID="lblYear1" runat="server"></aspxform:XLabel>
                                年 第
                                <aspxform:XLabel ID="lblWeekNumber1" runat="server"></aspxform:XLabel>
                                週 (
                                <aspxform:XLabel ID="lblWeekStartDate1" runat="server"></aspxform:XLabel>
                                ~
                                <aspxform:XLabel ID="lblWeekEndDate1" runat="server"></aspxform:XLabel>
                                )
                            </div>
                        </div>
                        <div class="row TBborder border-top-0">
                            <div class="col-2 Title bg-gray">
                                日期
                            </div>
                            <div class="col-10 Title bg-gray">
                                <div class="row w-100">
                                    <div class="col">
                                        <aspxform:XLabel ID="lblSbuDate1" runat="server"></aspxform:XLabel>(日)
                                    </div>
                                    <div class="col">
                                        <aspxform:XLabel ID="lblSbuDate2" runat="server"></aspxform:XLabel>(一)
                                    </div>
                                    <div class="col">
                                        <aspxform:XLabel ID="lblSbuDate3" runat="server"></aspxform:XLabel>(二)
                                    </div>
                                    <div class="col">
                                        <aspxform:XLabel ID="lblSbuDate4" runat="server"></aspxform:XLabel>(三)
                                    </div>
                                    <div class="col">
                                        <aspxform:XLabel ID="lblSbuDate5" runat="server"></aspxform:XLabel>(四)
                                    </div>
                                    <div class="col">
                                        <aspxform:XLabel ID="lblSbuDate6" runat="server"></aspxform:XLabel>(五)
                                    </div>
                                    <div class="col">
                                        <aspxform:XLabel ID="lblSbuDate7" runat="server"></aspxform:XLabel>(六)
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row TBborder border-top-0 border-bottom-0">
                            <div class="col-2 Title">
                                上午
                            </div>
                            <div class="col-10 Title">
                                <div class="row">
                                    <div class="col">
                                        <aspxform:XTextBox ID="txtDate1_M_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                    <div class="col">
                                        <aspxform:XTextBox ID="txtDate2_M_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                    <div class="col">
                                        <aspxform:XTextBox ID="txtDate3_M_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                    <div class="col">
                                        <aspxform:XTextBox ID="txtDate4_M_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                    <div class="col">
                                        <aspxform:XTextBox ID="txtDate5_M_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                    <div class="col">
                                        <aspxform:XTextBox ID="txtDate6_M_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                    <div class="col">
                                        <aspxform:XTextBox ID="txtDate7_M_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row TBborder border-top-0">
                            <div class="col-2 Title">
                                下午
                            </div>
                            <div class="col-10 Title">
                                <div class="row">
                                    <div class="col">
                                        <aspxform:XTextBox ID="txtDate1_A_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                    <div class="col">
                                        <aspxform:XTextBox ID="txtDate2_A_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                    <div class="col">
                                        <aspxform:XTextBox ID="txtDate3_A_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                    <div class="col">
                                        <aspxform:XTextBox ID="txtDate4_A_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                    <div class="col">
                                        <aspxform:XTextBox ID="txtDate5_A_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                    <div class="col">
                                        <aspxform:XTextBox ID="txtDate6_A_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                    <div class="col">
                                        <aspxform:XTextBox ID="txtDate7_A_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row TBborder mt-4">
                            <div class="col-12 Title table-warning">
                                重要訊息（客戶、競爭者以及市場…等等)
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-12 Title">
                                <aspxform:XTextBox ID="txtImportant" runat="server" Rows="5" CssClass="w-100 h-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder mt-4">
                        <div class="col-6 Title bg-gray Border-right">
                            本週工作檢討 (字數請於250字內)
                        </div>
                        <div class="col-6 Title bg-gray">
                            下週工作重點 (字數請於250字內)
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-6 Title Border-right">
                            <aspxform:XTextBox ID="txtReviewJob" runat="server" Rows="5" CssClass="w-100 h-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-6 Title">
                            <aspxform:XTextBox ID="txtNextWeekJob" runat="server" Rows="5" CssClass="w-100 h-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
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
                <input type="hidden" id="hidIsTemp" value="N" runat="server" />
                <input type="hidden" id="hidYear" />
                <input type="hidden" id="hidWeekNumber" />
                <input type="hidden" id="hidWeekStartDate" />
                <input type="hidden" id="hidWeekEndDate" />
                <input type="hidden" id="hidDate1" />
                <input type="hidden" id="hidDate2" />
                <input type="hidden" id="hidDate3" />
                <input type="hidden" id="hidDate4" />
                <input type="hidden" id="hidDate5" />
                <input type="hidden" id="hidDate6" />
                <input type="hidden" id="hidDate7" />
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
</body>
</html>
