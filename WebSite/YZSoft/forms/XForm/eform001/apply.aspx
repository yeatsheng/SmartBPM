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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/eform001/ucUsereFormHistory028.ascx" TagPrefix="uc3" TagName="ucUsereFormHistory028" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">
    private const string BindTable = "APP_EFORM_COMMON";
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM001";
        var srv = new FRM001Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_001", "出差報告書");
        Title = formName;
        uceFormHeader.FormName = formName;
        // 多國語處理
        InitializeLang();



        #region BPM綁定主表資料欄位
        dptSBuisnessTripDate.XDataBind = dptSBuisnessTripDate.GetBPMBindingString(masterTable);
        dptEBuisnessTripDate.XDataBind = dptEBuisnessTripDate.GetBPMBindingString(masterTable);
        hidArea.XDataBind = hidArea.GetBPMBindingString(masterTable);
        rblAreaId.XDataBind = rblAreaId.GetBPMBindingString(masterTable);
        txtBuisnessTripLocation.XDataBind = txtBuisnessTripLocation.GetBPMBindingString(masterTable);
        txtBuisnessTripPurpose.XDataBind = txtBuisnessTripPurpose.GetBPMBindingString(masterTable);
        txtVisitCompany.XDataBind = txtVisitCompany.GetBPMBindingString(masterTable);
        txtVisitCustomer.XDataBind = txtVisitCustomer.GetBPMBindingString(masterTable);
        txtBuisnessTripList.XDataBind = txtBuisnessTripList.GetBPMBindingString(masterTable);
        #endregion

        hidArea.HiddenExpress = string.Format("javascript('AreaIdValueChange',{0})", rblAreaId.XDataBind);


        Bind(srv);
    }

    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        //foreach (ListItem listItem in ddlApplicationType.Items)//dropdownlist申請種類
        //{
        //    listItem.Text = PageLangs.Get(string.Format("eform054_ApplicationType_{0}", listItem.Value), listItem.Text);
        //}


    }
    private void Bind(FRM001Service srv)
    {
        //atcAttachList.DataSource = srv.GetAttachList(LoginUser.UserID, LoginUser.CoCode);
        //atcAttachList.DataBind();


        //atcAttachForm028.DataSource = srv.GetAttachList(LoginUser.UserID, LoginUser.CoCode);
        //atcAttachForm028.DataBind();
        //atcAttachForm028001.DataSource = srv.GetAttachForm028001(LoginUser.UserID, LoginUser.CoCode);
        //atcAttachForm028001.DataBind();
        
        atcAttachList.DataSource = srv.GetAttachForm028001(LoginUser.UserID, LoginUser.CoCode);
        atcAttachList.DataBind();

    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("EFormName_001", "出差報告書")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
</head>
<body>
    
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR1" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <br />
                    
                    


                        <div class="col-12 ContentB BrText"> 
        <cc1:AutoComplete ID="atcAttachList" runat="server" ValueField="FormInstID" TextField="Folio" SearchField="FormInstID,Folio" ></cc1:AutoComplete>
        <aspxform:XHyperLink ID="linkAttach" runat="server" Visible="false" Target="_blank"></aspxform:XHyperLink>
    </div>
                    
                    
                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm001_CarClass", "出差時間：")%>
                        </div>
                        <div class="col-10 ContentB" >
                            <aspxform:XDateTimePicker ID="dptSBuisnessTripDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <aspxform:XLabel ID="XLabel1" runat="server" Text="至"></aspxform:XLabel>
                            <aspxform:XDateTimePicker ID="dptEBuisnessTripDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm001_CarClass", "出差地區：")%>
                        </div>
                        <div class="col-4 ContentA AlignL"> 
                            <aspxform:XTextBox ID="hidArea" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblAreaId" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" id="rblAreaId_1" type="radio" name="CarClassOptions" Text="國內" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblAreaId_2" type="radio" name="CarClassOptions" Text="國外"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm001_CarType", "出差地點：")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtBuisnessTripLocation" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm001_CarType", "出差目的：")%>
                        </div>
                        <div class="col-10 ContentB">
                              <aspxform:XTextBox ID="txtBuisnessTripPurpose" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>


                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("RequiredDate", "拜訪公司：")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtVisitCompany" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm001_CarportType", "拜訪對象")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtVisitCustomer" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>

                    </div>
                    <h2 class="SubTitle"><%=PageLangs.Get("EForm001_CarportType", "出差內容說明及建議事項")%></h2>
                    <aspxform:XTextBox ID="txtBuisnessTripList" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>

                    <div class="not007">
                        <h2 class="SubTitle" style="color: #831E16"><%=PageLangs.Get("EForm001_caption", "備註")%>
                        </h2>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm054_caption_1", "1、國外出差者需於回國後一週內提出此報告書。")%>
                        </p>

                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm054_caption_9", "2、需經部門主管，事業處主管簽核後，呈總經理核閱。")%>
                        </p>

                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm054_caption_9", "3、檢附出差報告與出差憑證申報費用，送至財會處審核。")%>
                        </p>
                    </div>


                    <div class="mt-4">
                        <!-- 各表單內容 -->
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" HasOption="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false"/>
                        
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
                <input type="hidden" id="Hidden2" runat="server">
                 <input type="hidden" id="Hidden3" runat="server">
                <input type="hidden" id="Hidden4" runat="server">
            </div>

            <div>
                <input type="hidden" id="Hidden5" runat="server">
                <input type="hidden" id="Hidden6" runat="server">
                <input type="hidden" id="Hidden7" runat="server">
                <input type="hidden" id="Hidden8" runat="server">
                <input type="hidden" id="Hidden9" runat="server">
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="Loading" runat="server"></uc3:loading>
        
    </form>
    <script type="text/javascript">
        $(document).ready(function () {
            //必填欄位
            validateMsg = {
                dptSBuisnessTripDateValue: '<%= PageLangs.Get("eform001_validate","請填出差日期") %>',
                dptEBuisnessTripDateValue: '<%= PageLangs.Get("eform001_validate","請填出差日期") %>',
                rblAreaIdValue: '<%= PageLangs.Get("eform001_validate","請選擇出差地區") %>',
                txtBuisnessTripLocationValue: '<%= PageLangs.Get("eform001_validate","請填寫出差地點") %>',
                txtBuisnessTripListValue: '<%= PageLangs.Get("eform001_validate","請填寫出差內容及建議事項") %>',
                isOverValue: '<%= PageLangs.Get("eform001_validate","出差期間大於一周，請確認出差期間是否正確!") %>',
                isWorkingDaysCONFIRMValue: '<%= PageLangs.Get("eform001_validate","出差啟程日期不可晚於出差回程日期!") %>',

            };


        });

    </script>
    <script src="../../scripts/eForm/eform001.js?20230705005"></script>
</body>
</html>
