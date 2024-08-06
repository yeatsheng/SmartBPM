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
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM001";
        var srv = new FRM001Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_001", "出差報告書");
        Title = formName;
        uceFormHeader.FormName = formName;
        var bpStation = GetBPstation();
        hidBpStation.Value = bpStation;
        // 多國語處理
        InitializeLang();


        if (Request["did"] != null)//草稿
        {
            //rblAreaId.Enabled = false;//出差地區
        }


        if (Request["tid"] != null)
        {
            atcAttachList.Enabled = false;
            dtpSBuisnessTripDate.Enabled = true;
            dtpEBuisnessTripDate.Enabled = true;
            rblAreaId.Enabled = false;
            txtBuisnessTripLocation.Enabled = false;
            txtBuisnessTripPurpose.Enabled = false;
            txtVisitCompany.Enabled = false;
            txtVisitCustomer.Enabled = false;
            txtBuisnessTripList.Enabled = false;
        }

        #region BPM綁定主表資料欄位
        dtpSBuisnessTripDate.XDataBind = dtpSBuisnessTripDate.GetBPMBindingString(masterTable);
        dtpEBuisnessTripDate.XDataBind = dtpEBuisnessTripDate.GetBPMBindingString(masterTable);
        hidArea.XDataBind = hidArea.GetBPMBindingString(masterTable);
        rblAreaId.XDataBind = rblAreaId.GetBPMBindingString(masterTable);
        txtBuisnessTripLocation.XDataBind = txtBuisnessTripLocation.GetBPMBindingString(masterTable);
        txtBuisnessTripPurpose.XDataBind = txtBuisnessTripPurpose.GetBPMBindingString(masterTable);
        txtVisitCompany.XDataBind = txtVisitCompany.GetBPMBindingString(masterTable);
        txtVisitCustomer.XDataBind = txtVisitCustomer.GetBPMBindingString(masterTable);
        txtBuisnessTripList.XDataBind = txtBuisnessTripList.GetBPMBindingString(masterTable);
        #endregion

        hidArea.HiddenExpress = string.Format("javascript('AreaIdValueChange',{0})", rblAreaId.XDataBind);
        atcAttachList.XDataBindText = atcAttachList.GetBPMBindingString(tableName: masterTable, colName: "AttachList");
        atcAttachList.XDataBindValue = atcAttachList.GetBPMBindingString(tableName: masterTable, colName: "AttachList");
        atcAttachList.Columns.Add(new AutoCompleteColumn { BaseFieldName = "FormInstID", Title = PageLangs.Get("DocNo", "單號"), Width = 150 });
        atcAttachList.Columns.Add(new AutoCompleteColumn { BaseFieldName = "Folio", Title = PageLangs.Get("EForm_FormHistory_eFormInfo", "表單資訊"), Width = 250 });
        
        hidFormUrl.XDataBind = hidFormUrl.GetBPMBindingString(masterTable);
        hidAttachFormUrl.XDataBind = hidAttachFormUrl.GetBPMBindingString(masterTable);
        linkAttach.HiddenExpress = string.Format("javascript('setAttachLink',{0})", hidAttachFormUrl.XDataBind);
        Bind(srv);
    }

    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        foreach (ListItem listItem in rblAreaId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm001_AreaId_{0}", listItem.Value), listItem.Text);
        }
    }
    private void Bind(FRM001Service srv)
    {
        atcAttachList.DataSource = srv.GetAttachForm028(LoginUser.UserID, LoginUser.CoCode);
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
     <script src="../../scripts/eForm/eform001.js?20240806001"></script>
<style>

.disabled {
    opacity: 0.5;
    pointer-events: none;
}

</style>
</head>
<body>

    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR1" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm001_attach", "附加出差申請表")%>
                        </div>
                        <div class="col-10">
                            <div class="row ContentB">  
                                <div class="col-12">
                                    <aspxform:XTextBox ID="hidAttachList" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <cc1:AutoComplete ID="atcAttachList" runat="server" ValueField="FormInstID" TextField="Folio" SearchField="FormInstID,Folio" OnClientSelectedValueChanged="atcAttachListOnChange"></cc1:AutoComplete>
                        <aspxform:XHyperLink ID="linkAttach" runat="server" Visible="false" Target="_blank"></aspxform:XHyperLink>
                                </div>
                                <aspxform:XTextBox ID="hidFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidAttachFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <div class="col-12 TableText">
                                    <span class="font-red"><%=PageLangs.Get("EForm001_detpmark", "(註：附加出差申請單將帶入出差申請期間)")%></span>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm001_TripDate", "出差期間")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDateTimePicker ID="dtpSBuisnessTripDate" BorderWidth=1 BorderColor=#DCDCDC runat=server ></aspxform:XDateTimePicker>
                            <aspxform:XLabel ID="XLabel1" runat="server" Text="至"></aspxform:XLabel>
                            <aspxform:XDateTimePicker ID="dtpEBuisnessTripDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm001_Area", "出差地區")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="hidArea" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblAreaId" runat="server" RepeatDirection="Horizontal" >
                                <asp:ListItem Value="1" id="rblAreaId_1" type="radio" name="AreaIdOptions" Text="國內" Selected="True" ></asp:ListItem>
                                <asp:ListItem Value="2" id="rblAreaId_2" type="radio" name="AreaIdOptions" Text="國外" ></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm001_TripLocation", "出差地點")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtBuisnessTripLocation" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm001_TripPurpose", "出差目的")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtBuisnessTripPurpose" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm001_VisitCompany", "拜訪公司")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtVisitCompany" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm001_VisitCustomer", "拜訪對象")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtVisitCustomer" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <h2 class="SubTitle"><%=PageLangs.Get("EForm001_TripList", "出差內容說明及建議事項")%></h2>
                    <aspxform:XTextBox ID="txtBuisnessTripList" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>

                    <div class="not007">
                        <h2 class="SubTitle" style="color: #831E16"><%=PageLangs.Get("EForm001_caption", "備註")%>
                        </h2>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm001_caption_1", "1、國外出差者需於回國後一週內提出此報告書。")%>
                        </p>

                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm001_caption_2", "2、需經部門主管，事業處主管簽核後，呈總經理核閱。")%>
                        </p>

                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm001_caption_3", "3、檢附出差報告與出差憑證申報費用，送至財會處審核。")%>
                        </p>
                    </div>


                    <div class="mt-4">
                        <!-- 各表單內容 -->
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" HasOption="true"></uc3:ucSelectCoSign>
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
                <input type="hidden" id="hidBpStation" runat="server">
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
        <uc3:loading ID="Loading" runat="server"></uc3:loading>

    </form>
    <script type="text/javascript">
        TOPCO.FnsReady.push(function () {

        });

        //必填欄位
        validateMsg = {
            AttachListValue: '<%= PageLangs.Get("eform001_AttachLis","請附加出差申請表") %>',
                dtpSBuisnessTripDateValue: '<%= PageLangs.Get("eform001_alert1","請填出差開始日期") %>',
                dtpEBuisnessTripDateValue: '<%= PageLangs.Get("eform001_alert2","請填出差結束日期") %>',
                rblAreaIdValue: '<%= PageLangs.Get("eform001_alert3","請選擇出差地區") %>',
                txtBuisnessTripLocationValue: '<%= PageLangs.Get("eform001_alert4","請填寫出差地點") %>',
                txtBuisnessTripListValue: '<%= PageLangs.Get("eform001_alert5","請填寫出差內容及建議事項") %>',
                isOverValue: '<%= PageLangs.Get("eform001_alert6","出差期間大於一周，請確認出差期間是否正確!") %>',
                isWorkingDaysCONFIRMValue: '<%= PageLangs.Get("eform001_alert7","出差啟程日期不可晚於出差回程日期!") %>',
                starS: '<%= PageLangs.Get("eform001_starS","出差起始日：") %>',
                starE: '<%= PageLangs.Get("eform001_starE","出差結束日：") %>',

            };

    </script>   
</body>
</html>
