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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM003";
        var srv = new FRM003Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_003", "個人教育訓練報告書");
        Title = formName;
        uceFormHeader.FormName = formName;
        // 多國語處理
        InitializeLang();

        #region BPM綁定主表資料欄位
        hidArea.XDataBind = hidArea.GetBPMBindingString(masterTable);
        rblAreaId.XDataBind = rblAreaId.GetBPMBindingString(masterTable);
        lblBuisnessTripLocation.XDataBind = lblBuisnessTripLocation.GetBPMBindingString(masterTable);
        uctBuisnessTripPurpose.XDataBind = uctBuisnessTripPurpose.GetBPMBindingString(masterTable);
        lblVisitCompany.XDataBind = lblVisitCompany.GetBPMBindingString(masterTable);
        lblVisitCustomer.XDataBind = lblVisitCustomer.GetBPMBindingString(masterTable);
        uctBuisnessTripList.XDataBind = uctBuisnessTripList.GetBPMBindingString(masterTable);
        hidSBuisnessTripDate.XDataBind = hidSBuisnessTripDate.GetBPMBindingString(masterTable);
        hidEBuisnessTripDate.XDataBind = hidEBuisnessTripDate.GetBPMBindingString(masterTable);
        hidEBuisnessTripDate.HiddenExpress = string.Format("javascript('genBuisnessTripDate',{0})", hidEBuisnessTripDate.XDataBind);

        #endregion
        var formData = GetFormData<Form003Data>();
        var FormUrl = formData.FRM003.FormUrl;
        var AttachList = formData.FRM003.AttachList;
        if (string.IsNullOrEmpty(FormUrl))
        {
            XHyperLink1.Visible = false;
        }
        else
        {
            XHyperLink1.NavigateUrl = ResolveUrl(FormUrl);
            XHyperLink1.Text = AttachList;
            XHyperLink1.Visible = true;
        }

    }
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        foreach (ListItem listItem in rblAreaId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm003_AreaId_{0}", listItem.Value), listItem.Text);
        }
    }


</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("EFormName_003", "個人教育訓練報告書")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713003">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624003"></script>
    <script src="../../scripts/eForm/eform003.js?20240806003"></script>
</head>
    
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm003_attachApprove", "出差申請表")%>
                        </div>
                        <div class="col-10">
                            <div class="row ContentB">  
                                <div class="col-12">
                                    <aspxform:XHyperLink ID="XHyperLink1" runat="server" Target="_blank"  CssClass="left-align-link"></aspxform:XHyperLink>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_TripDate", "出差期間")%>
                        </div>
                        <div class="col-10 ContentB" >
                            <aspxform:XTextBox ID="hidSBuisnessTripDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidEBuisnessTripDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_Area", "出差地區")%>
                        </div>
                        <div class="col-4 ContentA AlignL"> 
                            <div class="col-4 ContentA AlignL"> 
                            <aspxform:XTextBox ID="hidArea" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblAreaId" runat="server" Enabled="false" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" id="rblAreaId_1" type="radio" name="CarClassOptions" Text="國內" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblAreaId_2" type="radio" name="CarClassOptions" Text="國外"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_TripLocation", "出差地點")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblBuisnessTripLocation" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_TripPurpose", "出差目的")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctBuisnessTripPurpose" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_VisitCompany", "拜訪公司")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblVisitCompany" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_VisitCustomer", "拜訪對象")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblVisitCustomer" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <h2 class="SubTitle"><%=PageLangs.Get("EForm003_TripList", "出差內容說明及建議事項")%></h2>
                    <div class="col-12 ContentB">
                        <uc3:ucHtmlText ID="uctBuisnessTripList" runat="server" />
                        </div>

                    <div class="not007">
                        <h2 class="SubTitle" style="color: #831E16"><%=PageLangs.Get("EForm003_caption", "備註")%>
                        </h2>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm003_caption_1", "1、國外出差者需於回國後一週內提出此報告書。")%>
                        </p>

                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm003_caption_2", "2、需經部門主管，事業處主管簽核後，呈總經理核閱。")%>
                        </p>

                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm003_caption_3", "3、檢附出差報告與出差憑證申報費用，送至財會處審核。")%>
                        </p>
                    </div>


                    <div class="mt-4">
                        <!-- 各表單內容 -->
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
                <input type="hidden" id="hfJsonFormData" runat="server">
                 <input type="hidden" id="hfBpStation" runat="server">
                <input type="hidden" id="Hidden1" runat="server">
            </div>

            <div>
                <input type="hidden" id="hfTempDataDid" runat="server">
                <input type="hidden" id="hfTempData" runat="server">
                <input type="hidden" id="hfDataPid" runat="server">
                <input type="hidden" id="hfDataTid" runat="server">
                <input type="hidden" id="hfIsReject" runat="server">
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        
    </form>

    <script type="text/javascript">
        //必填欄位
        validateMsg = {
            <%--AttachListValue: '<%= PageLangs.Get("eform003_AttachLis","請附加出差申請表") %>',
            dtpSBuisnessTripDateValue: '<%= PageLangs.Get("eform003_alert1","請填出差開始日期") %>',
            dtpEBuisnessTripDateValue: '<%= PageLangs.Get("eform003_alert2","請填出差結束日期") %>',
            rblAreaIdValue: '<%= PageLangs.Get("eform003_alert3","請選擇出差地區") %>',
            txtBuisnessTripLocationValue: '<%= PageLangs.Get("eform003_alert4","請填寫出差地點") %>',
            txtBuisnessTripListValue: '<%= PageLangs.Get("eform003_alert5","請填寫出差內容及建議事項") %>',
            isOverValue: '<%= PageLangs.Get("eform003_alert6","出差期間大於一周，請確認出差期間是否正確!") %>',
            isWorkingDaysCONFIRMValue: '<%= PageLangs.Get("eform003_alert7","出差啟程日期不可晚於出差回程日期!") %>',
            starS: '<%= PageLangs.Get("eform003_starS","出差起始日：") %>',
            starE: '<%= PageLangs.Get("eform003_starE","出差結束日：") %>',--%>

        };
    </script>
    
</body>
</html>
