<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var formData = GetFormData<Form071Data>();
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

        //一般人內容欄位
        uctJobTopic.XDataBind = uctJobTopic.GetBPMBindingString(d1Table);
        uctJobScript.XDataBind = uctJobScript.GetBPMBindingString(d1Table);
        lblSun.XDataBind = lblSun.GetBPMBindingString(d1Table);
        lblMon.XDataBind = lblMon.GetBPMBindingString(d1Table);
        lblTues.XDataBind = lblTues.GetBPMBindingString(d1Table);
        lblWed.XDataBind = lblWed.GetBPMBindingString(d1Table);
        lblThur.XDataBind = lblThur.GetBPMBindingString(d1Table);
        lblFri.XDataBind = lblFri.GetBPMBindingString(d1Table);
        lblSat.XDataBind = lblSat.GetBPMBindingString(d1Table);
        lblTotal.XDataBind = lblTotal.GetBPMBindingString(d1Table);
        lblSumSun.XDataBind = lblSumSun.GetBPMBindingString(masterTable);
        lblSumMon.XDataBind = lblSumMon.GetBPMBindingString(masterTable);
        lblSumTues.XDataBind = lblSumTues.GetBPMBindingString(masterTable);
        lblSumWed.XDataBind = lblSumWed.GetBPMBindingString(masterTable);
        lblSumThur.XDataBind = lblSumThur.GetBPMBindingString(masterTable);
        lblSumFri.XDataBind = lblSumFri.GetBPMBindingString(masterTable);
        lblSumSat.XDataBind = lblSumSat.GetBPMBindingString(masterTable);
        lblSumTotal.XDataBind = lblSumTotal.GetBPMBindingString(masterTable);

        //業務內容欄位       
        uctDate1_M_Desc.XDataBind = uctDate1_M_Desc.GetBPMBindingString(masterTable);
        uctDate1_A_Desc.XDataBind = uctDate1_A_Desc.GetBPMBindingString(masterTable);
        uctDate2_M_Desc.XDataBind = uctDate2_M_Desc.GetBPMBindingString(masterTable);
        uctDate2_A_Desc.XDataBind = uctDate2_A_Desc.GetBPMBindingString(masterTable);
        uctDate3_M_Desc.XDataBind = uctDate3_M_Desc.GetBPMBindingString(masterTable);
        uctDate3_A_Desc.XDataBind = uctDate3_A_Desc.GetBPMBindingString(masterTable);
        uctDate4_M_Desc.XDataBind = uctDate4_M_Desc.GetBPMBindingString(masterTable);
        uctDate4_A_Desc.XDataBind = uctDate4_A_Desc.GetBPMBindingString(masterTable);
        uctDate5_M_Desc.XDataBind = uctDate5_M_Desc.GetBPMBindingString(masterTable);
        uctDate5_A_Desc.XDataBind = uctDate5_A_Desc.GetBPMBindingString(masterTable);
        uctDate6_M_Desc.XDataBind = uctDate6_M_Desc.GetBPMBindingString(masterTable);
        uctDate6_A_Desc.XDataBind = uctDate6_A_Desc.GetBPMBindingString(masterTable);
        uctDate7_M_Desc.XDataBind = uctDate7_M_Desc.GetBPMBindingString(masterTable);
        uctDate7_A_Desc.XDataBind = uctDate7_A_Desc.GetBPMBindingString(masterTable);
        uctImportant.XDataBind = uctImportant.GetBPMBindingString(masterTable);

        //共有欄位
        uctReviewJob.XDataBind = uctReviewJob.GetBPMBindingString(masterTable);
        uctNextWeekJob.XDataBind = uctNextWeekJob.GetBPMBindingString(masterTable);

        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform071_FormName", "週行程表/週計畫表")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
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
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="true"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <div id="divNormal" runat="server">
                        <div class="row mt-4">
                        </div>
                        <table class="table" id="tableD1" runat="server" xdatasource="DataSource:BPMFORMDBConnString;TableName:FRM071_D1" dynamicarea="2,1">
                            <thead>
                                <tr class="bg-gray">
                                    <th scope="col" colspan="11">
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
                                    <th scope="col" style="width:5%;"><%=PageLangs.Get("eform071_GridLineNo", "項次")%></th>
                                    <th class="text-start" scope="col" style="width:22%;"><%=PageLangs.Get("eform071_Topic", "主題")%></th>
                                    <th class="text-start" scope="col" style="width:32%;"><%=PageLangs.Get("eform071_Script", "內容說明")%></th>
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
                                    <td class="align-middle text-start">
                                        <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                    </td>
                                    <td class="align-middle text-start">
                                         <uc3:ucHtmlText ID="uctJobTopic" runat="server" />
                                    </td>
                                    <td class="align-middle text-start">
                                         <uc3:ucHtmlText ID="uctJobScript" runat="server" />
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XLabel ID="lblSun" runat="server"></aspxform:XLabel>                                           
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XLabel ID="lblMon" runat="server"></aspxform:XLabel>                                         
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XLabel ID="lblTues" runat="server"></aspxform:XLabel>  
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XLabel ID="lblWed" runat="server"></aspxform:XLabel>  
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XLabel ID="lblThur" runat="server"></aspxform:XLabel>  
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XLabel ID="lblFri" runat="server"></aspxform:XLabel>  
                                    </td>
                                    <td class="align-middle">
                                        <aspxform:XLabel ID="lblSat" runat="server"></aspxform:XLabel>  
                                    </td>
                                    <td class="table-danger align-middle">
                                        <aspxform:XLabel ID="lblTotal" runat="server"></aspxform:XLabel>  
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                                <tr class="table-warning">
                                    <td colspan="3" class="align-middle"><%=PageLangs.Get("eform071_TotalHours", "合計時數")%></td>
                                    <td>
                                        <aspxform:XLabel ID="lblSumSun" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblSumMon" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblSumTues" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblSumWed" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblSumThur" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblSumFri" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblSumSat" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="lblSumTotal" runat="server"></aspxform:XLabel>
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
                            <div class="col-5 ContentB">
                                <uc3:ucHtmlText ID="uctDate1_M_Desc" runat="server" />
                            </div>
                            <div class="col-5 ContentB">
                                <uc3:ucHtmlText ID="uctDate1_A_Desc" runat="server" />
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title">
                                <aspxform:XLabel ID="lblSbuDate2" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Mon", "一")%>)
                            </div>
                            <div class="col-5 ContentB">
                                <uc3:ucHtmlText ID="uctDate2_M_Desc" runat="server" />
                            </div>
                            <div class="col-5 ContentB">
                                <uc3:ucHtmlText ID="uctDate2_A_Desc" runat="server" />
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title">
                                <aspxform:XLabel ID="lblSbuDate3" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Tues", "二")%>)
                            </div>
                            <div class="col-5 ContentB">
                                <uc3:ucHtmlText ID="uctDate3_M_Desc" runat="server" />
                            </div>
                            <div class="col-5 ContentB">
                                <uc3:ucHtmlText ID="uctDate3_A_Desc" runat="server" />
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title">
                                <aspxform:XLabel ID="lblSbuDate4" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Wed", "三")%>)
                            </div>
                            <div class="col-5 ContentB">
                                <uc3:ucHtmlText ID="uctDate4_M_Desc" runat="server" />
                            </div>
                            <div class="col-5 ContentB">
                                <uc3:ucHtmlText ID="uctDate4_A_Desc" runat="server" />
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title">
                                <aspxform:XLabel ID="lblSbuDate5" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Thur", "四")%>)
                            </div>
                            <div class="col-5 ContentB">
                                <uc3:ucHtmlText ID="uctDate5_M_Desc" runat="server" />
                            </div>
                            <div class="col-5 ContentB">
                                <uc3:ucHtmlText ID="uctDate5_A_Desc" runat="server" />
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title">
                                <aspxform:XLabel ID="lblSbuDate6" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Fri", "五")%>)
                            </div>
                            <div class="col-5 ContentB">
                                <uc3:ucHtmlText ID="uctDate6_M_Desc" runat="server" />
                            </div>
                            <div class="col-5 ContentB">
                                <uc3:ucHtmlText ID="uctDate6_A_Desc" runat="server" />
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title">
                                <aspxform:XLabel ID="lblSbuDate7" runat="server"></aspxform:XLabel>(<%=PageLangs.Get("eform071_Sat", "六")%>)
                            </div>
                            <div class="col-5 ContentB">
                                <uc3:ucHtmlText ID="uctDate7_M_Desc" runat="server" />
                            </div>
                            <div class="col-5 ContentB">
                                <uc3:ucHtmlText ID="uctDate7_A_Desc" runat="server" />
                            </div>
                        </div>
                        <div class="row TBborder mt-4">
                            <div class="col-12 Title table-warning">
                                <%=PageLangs.Get("eform071_Important", "重要訊息（客戶、競爭者以及市場…等等)")%>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-12 ContentB">
                                <uc3:ucHtmlText ID="uctImportant" runat="server" />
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
                        <div class="col-6 ContentB Border-right">
                            <uc3:ucHtmlText ID="uctReviewJob" runat="server" />
                        </div>
                        <div class="col-6 ContentB">
                            <uc3:ucHtmlText ID="uctNextWeekJob" runat="server" />
                        </div>
                    </div>
                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" />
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
                <input type="hidden" id="hidTitle" runat="server" />
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
        <script type="text/javascript">
            TOPCO.FnsReady.push(function () {
                $('#tableD1 span').removeClass('ml-1');
            });
        </script>
    </form>
</body>
</html>
