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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM031";
        var d1Table = "FRM031_D1";
        var srv = new FRM031Service(_dbSrv);
        var formData = GetFormData<Form031Data>();
        uceFormHeader.FormName = PageLangs.Get("eform031_FormName", "電腦程式需求單");

        lblSystemName.XDataBind = lblSystemName.GetBPMBindingString(masterTable);
        lblRequireClassName.XDataBind = lblRequireClassName.GetBPMBindingString(masterTable);
        lblFrequency.XDataBind = lblFrequency.GetBPMBindingString(masterTable);
        lblFinishDate.XDataBind = lblFinishDate.GetBPMBindingString(masterTable);
        lblGist.XDataBind = lblGist.GetBPMBindingString(masterTable);
        uctRequireList.XDataBind = uctRequireList.GetBPMBindingString(masterTable);
        uctBenefit.XDataBind = uctBenefit.GetBPMBindingString(masterTable);

        if (Request["tid"] != null)
        {
            var bpStation = GetBPstation();
            hidBpStation.Value = bpStation;

            if (bpStation.Equals("C"))
            {
                divCStation.Visible = true;
            }
        }
        atcReceiver.DataSource = srv.GetReceivers(formData.APP_EFORM_COMMON.Cocode);
        atcReceiver.DataBind();

        tableD1.SetGridAttr(d1Table);
        lblExpfinishDate.XDataBind = lblExpfinishDate.GetBPMBindingString(d1Table);
        lblExpfinishHour.XDataBind = lblExpfinishHour.GetBPMBindingString(d1Table);
        lblActfinishDate.XDataBind = lblActfinishDate.GetBPMBindingString(d1Table);
        lblDeliveryDate.XDataBind = lblDeliveryDate.GetBPMBindingString(d1Table);
        lblUpdateList.XDataBind = lblUpdateList.GetBPMBindingString(d1Table);
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform031_FormName", "電腦程式需求單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform031.js"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_System", "系統類別")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblSystemName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_RequireClass", "需求種類")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblRequireClassName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_Frequency", "使用頻率")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblFrequency" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_FinishDate", "期望完成日")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblFinishDate" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_Gist", "主旨")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblGist" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_RequireList", "需求說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctRequireList" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_Benefit", "效益說明")%>
                        </div>
                        <div class="col-10">
                            <uc3:ucHtmlText ID="uctBenefit" runat="server" />                                                
                        </div>
                    </div>
                    <div id="divCStation" class="d-none" runat="server">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm031_Forward", "轉單部門")%>
                            </div>
                            <div class="col-10 ContentB">
                                <div class="row">
                                    <div class="col-10">
                                        <aspxform:XDropDownList ID="ddlForward" DataValueField="" DataTextField="" runat="server" CssClass="w-100"></aspxform:XDropDownList>
                                    </div>
                                    <div class="col-10 mt-2">
                                        <span class="font-red"><%=PageLangs.Get("eform031_ForwardExp", "如果需要轉單，請選擇轉單的部門！")%></span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm031_ReceiveEmp", "接案人")%>
                            </div>
                            <div class="col-10 ContentB">
                                <div class="row">
                                    <div class="col-8">
                                        <div class="row">
                                            <div class="col-4">
                                                <cc1:AutoComplete ID="atcReceiver" TextField="empnamec" ValueField="empno"
                                                    runat="server" SearchField="empno,empnamec">
                                                    <Columns>
                                                        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px"
                                                            Title="工號" />
                                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="120px"
                                                            Title="員工姓名" />
                                                    </Columns>
                                                </cc1:AutoComplete>
                                            </div>
                                            <div class="col-2">
                                                <button class="btn btn-secondary" type="button" name="btnAdd" id="btnAdd" runat="server" onclick="addReceiver();"><%= PageLangs.Get("Add1", "新增") %></button>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-8 mt-2">
                                        <div class="row">
                                            <div class="col-6"><span class="font-red"><%=PageLangs.Get("eform031_ReceiveEmpExp", "請負責的MIS主管，選擇接案人！")%></span></div>
                                        </div>
                                    </div>
                                    <div class="col-8 mt-2">
                                        <div class="row">
                                            <div class="col-6">
                                                <table class="table table-bordered" id="receiverTable">
                                                    <thead>
                                                        <tr>
                                                            <th>&nbsp;</th>
                                                            <th align="center" valign="middle" style="background-color: #F1F1F1; font-weight: normal; font-style: normal; height: 26px;"><%=PageLangs.Get("EmpNo", "員工編號")%></th>
                                                            <th align="center" valign="middle" style="background-color: #F1F1F1; font-weight: normal; font-style: normal; height: 26px;"><%=PageLangs.Get("EForm_empname", "員工姓名")%></th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>                                        
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div id="divCStationAfter" class="d-none" runat="server">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm031_Forward", "轉單部門")%>
                            </div>
                            <div class="col-10">
                                <aspxform:XLabel ID="lblForward" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm031_ReceiveEmp", "接案人")%>
                            </div>
                            <div class="col-10">
                                <aspxform:XLabel ID="lblReceiveEmp" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                    </div>                    
                    <div id="divDStation" class="d-none" runat="server">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm031_DisposeList", "處理與影響說明")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtDisposeList" runat="server" Rows="6" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="col-2 mt-4 text-start h5"><span><%=PageLangs.Get("EForm031_ProjectUpdate", "■  專案進度與更新歷程")%></span></div>
                        <div class="row TBborder mt-4">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm031_AcceptDate", "接單日期")%>
                            </div>
                            <div class="col-2 ContentB">
                                <aspxform:XLabel ID="lblAcceptDate" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm031_ExpfinishDate", "預計完成日")%>
                            </div>
                            <div class="col-2 ContentB">
                                <aspxform:XDateTimePicker ID="dtpExpfinishDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            </div>
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm031_ExpfinishHour", "工時估算")%>
                            </div>
                            <div class="col-2 ContentB">
                                <aspxform:XTextBox ID="txtExpfinishHour" runat="server" CssClass="w-15" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox><%=PageLangs.Get("EForm031_Hour", "小時")%>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm031_ActfinishDate", "實際完成日")%>
                            </div>
                            <div class="col-2 ContentB">
                                <aspxform:XDateTimePicker ID="dtpActfinishDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            </div>
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm031_DeliveryDate", "交付驗收日")%>
                            </div>
                            <div class="col-6 ContentB">
                                <aspxform:XDateTimePicker ID="dtpDeliveryDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm031_UpdateList", "更新說明")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtUpdateList" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-12 mt-2 mb-2">
                                <button class="btn btn-secondary text-start" type="button" onclick="addD1Row();"><%=PageLangs.Get("EForm031_SaveFile", "存檔")%></button></div>
                        </div>
                        <table class="table table-bordered" id="tableD1" runat="server" dynamicarea="2,0">
                            <thead class="table-secondary">
                                <tr>
                                    <th class="d-none" style="width: 100px;" id="thGno" runat="server"></th>
                                    <th class="Title bg-gray TBborder">
                                        <%=PageLangs.Get("EForm031_UpdateHistory", "更新歷程")%>
                                    </th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="d-none" style="width: 100px;">
                                        <div class="Title RowStyle">
                                            <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></div>
                                    </td>
                                    <td class="pt-0 pl-0 pb-0 pr-0">
                                        <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                                <%=PageLangs.Get("EForm031_ExpfinishDate", "預計完成日")%>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblExpfinishDate" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-2 Title bg-gray">
                                                <%=PageLangs.Get("EForm031_ExpfinishHour", "工時估算")%>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblExpfinishHour" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                                <%=PageLangs.Get("EForm031_ActfinishDate", "實際完成日")%>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblActfinishDate" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-2 Title bg-gray">
                                                <%=PageLangs.Get("EForm031_DeliveryDate", "交付驗收日")%>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblDeliveryDate" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                                <%=PageLangs.Get("EForm031_UpdateList", "更新說明")%>
                                            </div>
                                            <div class="col-9 ContentB">
                                                <aspxform:XLabel ID="lblUpdateList" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-1 mt-5">
                                                <aspxform:XLabel ID="lblXDateTime" CssClass="fst-italic" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <div class="row TBborder">
                                            <div class="col-12 Title bg-gray">
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                            </tfoot>
                        </table>
                    </div>
                    <div id="divDStationAfter" class="d-none" runat="server">
                    </div>
                    <div id="divEStation" class="d-none" runat="server">
                        <div class="col-2 mt-4 text-start h5"><span><%=PageLangs.Get("EForm031_AcceptanceContent", "■  驗收內容")%></span></div>
                        <div class="row TBborder mt-4">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm031_CheckList", "驗收意見")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtCheckList" runat="server" Rows="6" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm031_CheckDate", "驗收日期")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDateTimePicker ID="dtpCheckDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            </div>
                        </div>
                    </div>
                    <div id="divEStationAfter" class="d-none" runat="server">
                        <div class="col-2 mt-4 text-start h5"><span><%=PageLangs.Get("EForm031_AcceptanceContent", "■  驗收內容")%></span></div>
                        <div class="row TBborder mt-4">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm031_CheckList", "驗收意見")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblCheckList" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm031_CheckDate", "驗收日期")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblCheckDate" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                    </div>













                    
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <div class="col-12">
                            <h2 class="SubTitle"><%=PageLangs.Get("eform031_Desc", "注意事項")%>：
                            </h2>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform031_Exp1", "1.請申請人員填寫需求說明，並於程式完成後，驗收時填寫驗收意見。")%>
                            </p>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform031_Exp2", "2.處理與影響說明，請程式設計人員詳實填寫。")%>
                            </p>
                        </div>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>                    
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                return applyDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                return applyDoTransaction(data);
            }

            TOPCO.FnsReady.push(function () {
                agent.findGridFromTableName('', 'FRM031_D1').clearBlocks();
            });
        </script>
    </form>
</body>
</html>
