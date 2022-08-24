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

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        divSbu.Visible = false;
        var masterTable = "FRM071";
        var srv = new FRM071Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform071_FormName", "週行程表/週計畫表");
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
                        <div class="row TBborder mt-4">
                            <div class="col-4 Title bg-gray">
                                <aspxform:XLabel ID="lblYear" runat="server"></aspxform:XLabel> 年 第 <aspxform:XLabel ID="lblWeekNumber" runat="server"></aspxform:XLabel> 週 ( <aspxform:XLabel ID="lblWeekStartDate" runat="server"></aspxform:XLabel> ~ <aspxform:XLabel ID="lblWeekEndDate" runat="server"></aspxform:XLabel> )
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
                        <div class="row TBborder border-top-0">
                            <div class="col-1 Title">
                                <input type="button" value="新增" />
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox2" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-2 Title">
                                <aspxform:XTextBox ID="XTextBox3" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox4" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox5" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox6" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox7" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox8" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox9" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox10" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox11" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <table dynamicarea="0,1">
                            <tbody>
                                <tr>
                                    <td>
                                        <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="XLabel1" runat="server" Text=""></aspxform:XLabel>
                                    </td>
                                    <td>
                                        <aspxform:XLabel ID="XLabel2" runat="server" Text=""></aspxform:XLabel>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <div id="divSbu" runat="server">
                        <div class="row TBborder mt-4">
                            <div class="col-12 Title bg-gray">
                                <aspxform:XLabel ID="lblYear1" runat="server"></aspxform:XLabel> 年 第 <aspxform:XLabel ID="lblWeekNumber1" runat="server"></aspxform:XLabel> 週 ( <aspxform:XLabel ID="lblWeekStartDate1" runat="server"></aspxform:XLabel> ~ <aspxform:XLabel ID="lblWeekEndDate1" runat="server"></aspxform:XLabel> )
                            </div>
                        </div>
                        <div class="row TBborder border-top-0">
                            <div class="col-5 Title bg-gray">
                                日期
                            </div>
                            <div class="col-1 Title bg-gray">
                                <aspxform:XLabel ID="lblSbuDate1" runat="server"></aspxform:XLabel>(日)
                            </div>
                            <div class="col-1 Title bg-gray">
                                <aspxform:XLabel ID="lblSbuDate2" runat="server"></aspxform:XLabel>(一)
                            </div>
                            <div class="col-1 Title bg-gray">
                                <aspxform:XLabel ID="lblSbuDate3" runat="server"></aspxform:XLabel>(二)
                            </div>
                            <div class="col-1 Title bg-gray">
                                <aspxform:XLabel ID="lblSbuDate4" runat="server"></aspxform:XLabel>(三)
                            </div>
                            <div class="col-1 Title bg-gray">
                                <aspxform:XLabel ID="lblSbuDate5" runat="server"></aspxform:XLabel>(四)
                            </div>
                            <div class="col-1 Title bg-gray">
                               <aspxform:XLabel ID="lblSbuDate6" runat="server"></aspxform:XLabel>(五)
                            </div>
                            <div class="col-1 Title bg-gray">
                                <aspxform:XLabel ID="lblSbuDate7" runat="server"></aspxform:XLabel>(六)
                            </div>
                        </div>
                        <div class="row TBborder border-top-0 border-bottom-0">
                            <div class="col-5 Title">
                                上午
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox12" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox13" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox14" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox25" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox15" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox16" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox17" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder border-top-0">
                            <div class="col-5 Title">
                                下午
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox18" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox19" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox20" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox21" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox22" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox23" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-1 Title">
                                <aspxform:XTextBox ID="XTextBox24" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder mt-4">
                            <div class="col-12 Title" style="background-color: #ffcc66;">
                                重要訊息（客戶、競爭者以及市場…等等)
                            </div>                            
                        </div>
                         <div class="row TBborder">
                             <div class="col-12 Title">
                                <aspxform:XTextBox ID="XTextBox1" runat="server" Rows="5" CssClass="w-100 h-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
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
                            <aspxform:XTextBox ID="XTextBox26" runat="server" Rows="5" CssClass="w-100 h-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-6 Title">
                            <aspxform:XTextBox ID="XTextBox27" runat="server" Rows="5" CssClass="w-100 h-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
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
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
</body>
</html>
