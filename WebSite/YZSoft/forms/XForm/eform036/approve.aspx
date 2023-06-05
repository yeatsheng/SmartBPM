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
        var masterTable = "FRM036";
        var d1Table = "FRM036_D1";
        var d2Table = "FRM036_D2";
        var srv = new FRM036Service(_dbSrv);

        lblSystemName.XDataBind = lblSystemName.GetBPMBindingString(masterTable);
        lblFinishDate.XDataBind = lblFinishDate.GetBPMBindingString(masterTable);
        lblGist.XDataBind = lblGist.GetBPMBindingString(masterTable);
        uctRemark.XDataBind = uctRemark.GetBPMBindingString(masterTable);
        tableD1.SetGridAttr(d1Table);
        lblChangeInfo.XDataBind = lblChangeInfo.GetBPMBindingString(d1Table);
        lblPlatFormName.XDataBind = lblPlatFormName.GetBPMBindingString(d1Table);
        tableD2.SetGridAttr(d2Table);
        uctSourceData1.XDataBind = uctSourceData1.GetBPMBindingString(d2Table);
        uctChangeData1.XDataBind = uctChangeData1.GetBPMBindingString(d2Table);
        uctChangeData2.XDataBind = uctChangeData2.GetBPMBindingString(d2Table);
        uctChangeData3.XDataBind = uctChangeData3.GetBPMBindingString(d2Table);
        lblChangeColumnName.XDataBind = lblChangeColumnName.GetBPMBindingString(d2Table);

        // 多國語處理
        InitializeLang();
    }
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        uceFormHeader.FormName = PageLangs.Get("eform036_FormName", "資料異動申請單");
        ucSelectCoSign.DialogBtnText = PageLangs.Get("EForm005_staff unit", "會簽幕僚單位");
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform036.js"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm036_SystemId", "系統類別")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblSystemName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm036_FinishDate", "需求完成日")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblFinishDate" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                             <%=PageLangs.Get("EForm036_Gist", "主旨")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblGist" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm036_Remark", "原因說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctRemark" runat="server" />
                        </div>
                    </div>                   
                    <div class="mt-4">
                        <table class="table table-bordered" id="tableD1" runat="server">
                            <thead class="table-secondary">
                                <tr class="table-warning">
                                    <td class="d-none"></td>
                                    <td>
                                        <div class="row TitleTleft">
                                            <div class="col-12">
                                                <span class="font-red">*</span>
                                                <span class="fw-bolder"><%=PageLangs.Get("EForm036_ApproveType", "異動資料")%></span>
                                                <span id="weberpexp" class="d-none"><%=PageLangs.Get("EForm036_WebERPExp", "(成本中心異動, 將提報原始及異動後之單位主管簽核)")%></span>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="d-none">
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                    <td style="padding:0px 0px 0px 0px;">
                                        <div id="divChangeInfo" class="row bg-yellow TitleTleft fw-bolder">
                                            <div class="col-12 pt-2 pb-2">
                                                <aspxform:XLabel ID="lblChangeInfo" runat="server"></aspxform:XLabel>
                                                <aspxform:XLabel ID="lblPlatFormName" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <table class="table table-bordered" id="tableD2" runat="server">
                                            <thead class="table-secondary">
                                                <tr>
                                                    <td class="table-warning"></td>
                                                    <td class="table-warning fw-bolder"><%=PageLangs.Get("EForm036_ApproveType", "異動欄位")%></td>
                                                    <td class="table-secondary fw-bolder"><%=PageLangs.Get("EForm036_ApproveType", "原始資料")%></td>
                                                    <td class="table-danger fw-bolder"><%=PageLangs.Get("EForm036_ApproveType", "異動資料")%></td>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr>
                                                    <td class="bg-yellow align-middle">
                                                        <aspxform:XGridLineNo ID="gnoD2" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                                    <td class="bg-yellow w-15">
                                                        <aspxform:XLabel ID="lblChangeColumnName" runat="server"></aspxform:XLabel>
                                                    </td>
                                                    <td class="table-light">
                                                        <uc3:ucHtmlText ID="uctSourceData1" runat="server" />
                                                    </td>
                                                    <td class="bg-red">
                                                        <uc3:ucHtmlText ID="uctChangeData1" runat="server" />
                                                        <uc3:ucHtmlText ID="uctChangeData2" runat="server" />
                                                        <uc3:ucHtmlText ID="uctChangeData3" runat="server" />
                                                    </td>
                                                </tr>
                                            </tbody>
                                            <tfoot>
                                            </tfoot>
                                        </table>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                            </tfoot>
                        </table>
                    </div>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <div class="col-12">
                            <h2 class="SubTitle"><%=PageLangs.Get("eform036_Desc", "注意事項")%>：
                            </h2>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform036_Exp1", "1.原因說明欄請詳填修改理由。")%>
                            </p>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform036_Exp2", "2.選取表單異動時，")%><span class="fw-bolder"><%=PageLangs.Get("eform036_Exp2_1", "僅能異動自己發起且已歸檔的表單")%></span><%=PageLangs.Get("eform036_Exp2_2", "，可透過查詢功能查詢欲異動的表單，並選擇為異動資料。")%>
                            </p>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform036_Exp3", "3.選取表單異動時，此資料異動申請除原應簽核人員外，另將送至原表單的簽核人員進行簽核。")%>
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
			//表單載入後事件
        });
        </script>
    </form>
</body>
</html>
