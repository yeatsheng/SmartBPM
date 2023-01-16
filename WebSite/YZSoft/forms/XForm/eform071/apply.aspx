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
        var formData = GetFormData<Form071Data>();
        if (formData != null && formData.APP_EFORM_COMMON.IsBatchHandler == true)
        {
            hidIsBatchHandler.Text = "true";
            uceFormApply.HasSave = true;
            uceFormApply.HasApprove = false;
        }
        hidIsSbu.Value = formData.FRM071.IsSbu.ToString();
        hidTitle.Value = formData.APP_EFORM_COMMON.Title;
        if(formData.FRM071.IsSbu)
        {
            divNormal.Visible = false;
        }
        else
        {
            divSbu.Visible = false;
        }
        var masterTable = "FRM071";
        var d1Table = "FRM071_D1";
        var srv = new FRM071Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform071_FormName", "週行程表/週計畫表");

        if (formData.FRM071_D1.Count > 0)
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

        txtSun.HiddenExpress = string.Format("javascript('IsNaN',{0})", txtSun.XDataBind);
        txtMon.HiddenExpress = string.Format("javascript('IsNaN',{0})", txtMon.XDataBind);
        txtTues.HiddenExpress = string.Format("javascript('IsNaN',{0})", txtTues.XDataBind);
        txtWed.HiddenExpress = string.Format("javascript('IsNaN',{0})", txtWed.XDataBind);
        txtThur.HiddenExpress = string.Format("javascript('IsNaN',{0})", txtThur.XDataBind);
        txtFri.HiddenExpress = string.Format("javascript('IsNaN',{0})", txtFri.XDataBind);
        txtSat.HiddenExpress = string.Format("javascript('IsNaN',{0})", txtSat.XDataBind);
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
    <script src="../../scripts/eForm/Numeral.js"></script>
    <script src="../../scripts/eForm/eform071.js"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="false"></uc3:uceFormHeader>
                <aspxform:XTextBox ID="hidIsBatchHandler" runat="server" HiddenInput="true"></aspxform:XTextBox>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <div id="divNormal" runat="server">
                        <div class="row mt-4">
                        </div>
                        <table class="table" id="tableD1" runat="server" xdatasource="DataSource:BPMFORMDBConnString;TableName:FRM071_D1" dynamicarea="2,1">
                            <thead>
                                <tr class="bg-gray">
                                    <th scope="col" colspan="12">
                                        <aspxform:XLabel ID="lblYear" runat="server"></aspxform:XLabel>
                                        <%=PageLangs.Get("eform071_Year", "年")%> <%=PageLangs.Get("eform071_The", "第")%>
                                <aspxform:XLabel ID="lblWeekNumber" runat="server"></aspxform:XLabel>
                                        <%=PageLangs.Get("eform071_Week", "週")%> (
                                <aspxform:XLabel ID="lblWeekStartDate" runat="server"></aspxform:XLabel>
                                        ~
                                <aspxform:XLabel ID="lblWeekEndDate" runat="server"></aspxform:XLabel>
                                        )</th>                                   
                                </tr>
                                <tr class="bg-gray">
                                    <th scope="col" style="width:3%;"></th>
                                    <th scope="col"><%=PageLangs.Get("eform071_GridLineNo", "項次")%></th>
                                    <th scope="col"><%=PageLangs.Get("eform071_Topic", "主題")%></th>
                                    <th scope="col"><%=PageLangs.Get("eform071_Script", "內容說明")%></th>
                                    <th scope="col" style="width:5%;"><aspxform:XLabel ID="lblDate1" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Sun", "日")%>)</th>
                                    <th scope="col" style="width:5%;"><aspxform:XLabel ID="lblDate2" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Mon", "一")%>)</th>
                                    <th scope="col" style="width:5%;"><aspxform:XLabel ID="lblDate3" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Tues", "二")%>)</th>
                                    <th scope="col" style="width:5%;"><aspxform:XLabel ID="lblDate4" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Wed", "三")%>)</th>
                                    <th scope="col" style="width:5%;"><aspxform:XLabel ID="lblDate5" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Thur", "四")%>)</th>
                                    <th scope="col" style="width:5%;"><aspxform:XLabel ID="lblDate6" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Fri", "五")%>)</th>
                                    <th scope="col" style="width:5%;"><aspxform:XLabel ID="lblDate7" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Sat", "六")%>)</th>
                                    <th scope="col" style="width:6%;"><%=PageLangs.Get("eform071_CumulativeHours", "累計時數")%></th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="text-start align-middle">
                                        <a onclick="DelRow(this);" style="cursor: pointer;">
                                            <img src="../../images/eform/trash.gif" style="border-width: 0px;">
                                        </a>
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XTextBox ID="txtJobTopic" MaxLength="50" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.JobTopic"></aspxform:XTextBox>
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XTextBox ID="txtJobScript" MaxLength="200" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.JobScript"></aspxform:XTextBox>
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XTextBox ID="txtSun" runat="server" CssClass="w-100 d-grid" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Sun"></aspxform:XTextBox>
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XTextBox ID="txtMon" runat="server" CssClass="w-100 d-grid" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Mon"></aspxform:XTextBox>
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XTextBox ID="txtTues" runat="server" CssClass="w-100 d-grid" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Tues"></aspxform:XTextBox>
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XTextBox ID="txtWed" runat="server" CssClass="w-100 d-grid" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Wed"></aspxform:XTextBox>
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XTextBox ID="txtThur" runat="server" CssClass="w-100 d-grid" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Thur"></aspxform:XTextBox>
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XTextBox ID="txtFri" runat="server" CssClass="w-100 d-grid" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Fri"></aspxform:XTextBox>
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XTextBox ID="txtSat" runat="server" CssClass="w-100 d-grid" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Sat"></aspxform:XTextBox>
                                    </td>
                                    <td class="table-danger align-middle">
                                        <aspxform:XTextBox ID="txtTotal" runat="server" CssClass="w-100 bg-white d-grid" BorderColor="#DCDCDC" BorderWidth="1" XDataBind="BPMFORMDBConnString:FRM071_D1.Total" 
                                            Express="javascript('everysum',BPMFORMDBConnString:FRM071_D1.Sun,BPMFORMDBConnString:FRM071_D1.Mon,BPMFORMDBConnString:FRM071_D1.Tues,BPMFORMDBConnString:FRM071_D1.Wed,BPMFORMDBConnString:FRM071_D1.Thur,BPMFORMDBConnString:FRM071_D1.Fri,BPMFORMDBConnString:FRM071_D1.Sat)" Enabled="false"></aspxform:XTextBox>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                                <tr>
                                    <td colspan="12"><button class="btn btn-secondary text-start" type="button" onclick="AddRow()"><%=PageLangs.Get("Add", "新增")%></button></td>
                                </tr>
                                <tr class="table-warning">
                                    <td colspan="4"><%=PageLangs.Get("eform071_TotalHours", "合計時數")%></td>
                                    <td>
                                        <aspxform:XTextBox ID="txtSumSun" runat="server" CssClass="w-100 bg-white d-grid" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Sun)" Enabled="false"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtSumMon" runat="server" CssClass="w-100 bg-white d-grid" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Mon)" Enabled="false"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtSumTues" runat="server" CssClass="w-100 bg-white d-grid" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Tues)" Enabled="false"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtSumWed" runat="server" CssClass="w-100 bg-white d-grid" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Wed)" Enabled="false"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtSumThur" runat="server" CssClass="w-100 bg-white d-grid" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Thur)" Enabled="false"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtSumFri" runat="server" CssClass="w-100 bg-white d-grid" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Fri)" Enabled="false"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtSumSat" runat="server" CssClass="w-100 bg-white d-grid" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Sat)" Enabled="false"></aspxform:XTextBox>
                                    </td>
                                    <td>
                                        <aspxform:XTextBox ID="txtSumTotal" runat="server" CssClass="w-100 bg-white d-grid" BorderColor="#DCDCDC" BorderWidth="1" Express="javascript('sum',BPMFORMDBConnString:FRM071_D1.Total)" Enabled="false"></aspxform:XTextBox>
                                    </td>
                                </tr>
                            </tfoot>
                        </table>                        
                    </div>
                    <div id="divSbu" runat="server">
                        <div class="row TBborder mt-4">
                            <div class="col-12 Title bg-gray">
                                <aspxform:XLabel ID="lblYear1" runat="server"></aspxform:XLabel>
                                <%=PageLangs.Get("eform071_Year", "年")%> <%=PageLangs.Get("eform071_The", "第")%>
                                <aspxform:XLabel ID="lblWeekNumber1" runat="server"></aspxform:XLabel>
                                <%=PageLangs.Get("eform071_Week", "週")%> (
                                <aspxform:XLabel ID="lblWeekStartDate1" runat="server"></aspxform:XLabel>
                                ~
                                <aspxform:XLabel ID="lblWeekEndDate1" runat="server"></aspxform:XLabel>
                                )
                            </div>
                        </div>
                        <div class="row TBborder border-top-0">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("Date", "日期")%>
                            </div>
                            <div class="col-5 Title bg-gray">
                                <%=PageLangs.Get("AM", "上午")%>
                            </div>
                            <div class="col-5 Title bg-gray">
                                <%=PageLangs.Get("PM", "下午")%>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title">
                                <aspxform:XLabel ID="lblSbuDate1" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Sun", "日")%>)
                            </div>
                            <div class="col-5 Title">
                                <aspxform:XTextBox ID="txtDate1_M_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-5 Title">
                                <aspxform:XTextBox ID="txtDate1_A_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title">
                                <aspxform:XLabel ID="lblSbuDate2" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Mon", "一")%>)
                            </div>
                            <div class="col-5 Title">
                                <aspxform:XTextBox ID="txtDate2_M_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-5 Title">
                                <aspxform:XTextBox ID="txtDate2_A_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title">
                                <aspxform:XLabel ID="lblSbuDate3" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Tues", "二")%>)
                            </div>
                            <div class="col-5 Title">
                                <aspxform:XTextBox ID="txtDate3_M_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-5 Title">
                                <aspxform:XTextBox ID="txtDate3_A_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title">
                                <aspxform:XLabel ID="lblSbuDate4" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Wed", "三")%>)
                            </div>
                            <div class="col-5 Title">
                                <aspxform:XTextBox ID="txtDate4_M_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-5 Title">
                                <aspxform:XTextBox ID="txtDate4_A_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title">
                                <aspxform:XLabel ID="lblSbuDate5" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Thur", "四")%>)
                            </div>
                            <div class="col-5 Title">
                                <aspxform:XTextBox ID="txtDate5_M_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-5 Title">
                                <aspxform:XTextBox ID="txtDate5_A_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title">
                                <aspxform:XLabel ID="lblSbuDate6" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Fri", "五")%>)
                            </div>
                            <div class="col-5 Title">
                                <aspxform:XTextBox ID="txtDate6_M_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-5 Title">
                                <aspxform:XTextBox ID="txtDate6_A_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title">
                                <aspxform:XLabel ID="lblSbuDate7" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Sat", "六")%>)
                            </div>
                            <div class="col-5 Title">
                                <aspxform:XTextBox ID="txtDate7_M_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-5 Title">
                                <aspxform:XTextBox ID="txtDate7_A_Desc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder mt-4">
                            <div class="col-12 Title table-warning">
                                <%=PageLangs.Get("eform071_Important", "重要訊息（客戶、競爭者以及市場…等等)")%>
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
                            <%=PageLangs.Get("eform071_ReviewJob", "本週工作檢討 (字數請於250字內)")%>
                        </div>
                        <div class="col-6 Title bg-gray">
                            <%=PageLangs.Get("eform071_NextWeekJob", "下週工作重點 (字數請於250字內)")%>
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
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidIsTemp" value="N" runat="server" />
                <input type="hidden" id="hidIsSbu" runat="server" />
                <input type="hidden" id="hidTitle" runat="server" />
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
    <script type="text/javascript">
        TOPCO.FnsReady.push(function () {
            if ($('#hidIsTemp').val() === 'N' && $('#hidIsSbu').val() === 'False') {
                GetPlan();
            }
            if ($('#hidIsBatchHandler input').val() == 'true') {
                $('#Custom_Approve_XButton').removeClass('d-none');
            }
        });
        validateMsg = {
            txtSumSunValue: '<%= PageLangs.Get("eform071_validate_txtSumSunValue","週日合計時數超過24小時") %>',
            txtSumMonValue: '<%= PageLangs.Get("eform071_validate_txtSumMonValue","週一合計時數超過24小時") %>',
            txtSumTuesValue: '<%= PageLangs.Get("eform071_validate_txtSumTuesValue","週二合計時數超過24小時") %>',
            txtSumWedValue: '<%= PageLangs.Get("eform071_validate_txtSumWedValue","週三合計時數超過24小時") %>',
            txtSumThurValue: '<%= PageLangs.Get("eform071_validate_txtSumThurValue","週四合計時數超過24小時") %>',
            txtSumFriValue: '<%= PageLangs.Get("eform071_validate_txtSumFriValue","週五合計時數超過24小時") %>',
            txtSumSatValue: '<%= PageLangs.Get("eform071_validate_txtSumSatValue","週六合計時數超過24小時") %>',
            IsNaNValue: '<%= PageLangs.Get("eform071_validate_IsNaNError","時數需為數字！") %>',
        };      
    </script>
</body>
</html>
