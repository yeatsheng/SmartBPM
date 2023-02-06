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
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM054";
        uceFormHeader.FormName = PageLangs.Get("eform054_FormName", "停車位(台北汽車臨停)申請單");
    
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
    <script src="../../scripts/eForm/eform054.js?20230206001"></script>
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

                    <div class="row TBborder mt-4">
                        
                        <div class="col-2 Title bg-light-gray">
                            <span class="font-red">*</span>
                            <%= PageLangs.Get("eform094_label_AnnounceRange","申請種類") %>
                        </div>
                        <div class="col-2 ContentB">
                            <aspxform:XDropDownList ID="ddlAnnounceRangeValue" runat="server"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidAnnounceRange" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        
                    </div>
                    <div class="row TBborder" id="div_parking">

                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_MailSource", "車輛類別")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="disMailSource" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblMailSource" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblMailSource_1" type="radio" name="MailSoureOptions" Text="機車" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblMailSource_2" type="radio" name="MailSoureOptions" Text="轎車"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblMailSource_3" type="radio" name="MailSoureOptions" Text="休旅車"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                        </div>
      
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_MailNumber", "車輛牌照號碼")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtMailNumber" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm112_ExpressCompany", "車輛型式")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtExpressCompany" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm112_MailNumber", "顏色")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <aspxform:XTextBox ID="XTextBox1" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm112_ExpressCompany", "排氣量")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <aspxform:XTextBox ID="XTextBox2" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm112_MailNumber", "需求日期")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <aspxform:XDateTimePicker ID="dptSignDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            </div>
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm112_ExpressCompany", "車位種類")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <div class="form-check form-check-inline">
                                    <aspxform:XTextBox ID="XTextBox3" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XRadioButtonList ID="XRadioButtonList1" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="1" id="rbltype_1" type="radio" name="MailSoureOptions" Text="免費停車位" Selected="True"></asp:ListItem>
                                        <asp:ListItem Value="2" id="rbltype_2" type="radio" name="MailSoureOptions" Text="收費停車位"></asp:ListItem>
                                    </aspxform:XRadioButtonList>
                                </div>
                            </div>
                        </div>

                        

                    </div>

                    <div class="row TBborder" id="div_Tempparking">
     
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_MailNumber", "車輛牌照號碼")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="XTextBox5" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm112_ExpressCompany", "車輛型式")%>
                        </div>
                            <div class="col-4 ContentA AlignL">
                                <asp:DropDownList CssClass="form-select" ID="ddlFromLocation" runat="server" DataTextField="LOC_DESC" DataValueField="LOCATION">
                                </asp:DropDownList>
                            </div>
                    </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm112_MailNumber", "顏色")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <aspxform:XTextBox ID="XTextBox7" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm112_ExpressCompany", "來賓姓名或單位")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <aspxform:XTextBox ID="XTextBox8" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm112_MailNumber", "需求日期")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <aspxform:XDateTimePicker ID="XDateTimePicker1" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            </div>
                            
                        </div>

                    </div>






                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" />
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" />
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" />
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                    <uc3:uceFormComment ID="uceFormComment" runat="server" />

                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                    <uc3:uceFormApply ID="uceFormApply" runat="server" />
                </div>
      
            </section>
            <footer>
            </footer>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
    <script type="text/javascript">
        $(document).ready(function () {
            validateMsg = {
                ddlAnnounceRangeValue: '<%= PageLangs.Get("eform094_validate_AnnounceRange","請選擇公告範圍") %>',
                ddlAnnounceRangeClassValue: '<%= PageLangs.Get("eform094_validate_AnnounceRangeClass","請選擇申請類型") %>',
                atcRoutineAnnounceDeptno: '<%= PageLangs.Get("eform094_validate_RoutineAnnounceDeptno","請選擇例行性公告部門") %>',
                libEmailAnnounceCocodeList: '<%= PageLangs.Get("eform094_validate_EmailAnnounceCocode","請選擇Email公告公司別") %>',
                txtEmailAnnounceTopic: '<%= PageLangs.Get("eform094_validate_EmailAnnounceTopic","請輸入Email主旨") %>',
                txtEmailAnnounceContent: '<%= PageLangs.Get("eform094_validate_EmailAnnounceContent","請輸入Email內容") %>',
                ddlEIPAnnounceDeptValue: '<%= PageLangs.Get("eform094_validate_EIPAnnounceDept","請選擇公告部門") %>',
                ddlEIPAnnounceClassValue: '<%= PageLangs.Get("eform094_validate_EIPAnnounceClass","請選擇公告類別") %>',
                libEIPAnnounceCocodeList: '<%= PageLangs.Get("eform094_validate_EIPAnnounceCocode","請選擇EIP公告公司別") %>',
                txtEIPAnnounceTopic: '<%= PageLangs.Get("eform094_validate_EIPAnnounceTopic","請輸入EIP主旨") %>',
                txtEIPAnnounceContent: '<%= PageLangs.Get("eform094_validate_EIPAnnounceContent","請輸入EIP內容") %>',
                dtpEIPAnnounceDate: '<%= PageLangs.Get("eform094_validate_EIPAnnounceDate","請選擇EIP公告期限") %>',
                dtpEIPAnnounceDateSE: '<%= PageLangs.Get("eform094_validate_EIPAnnounceDateSE","請確認EIP公告期限起訖時間") %>',
            };

            TOPCO.FnBeforeDraft = function (data) {
                return doTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                return doTransaction(data);
            }

        });
        TOPCO.FnsReady.push(function () {

            var rows = agent.FormTablesByName['FRM094_D1'].Rows;

            if (rows.length === 0 && agent.findGridFromTableName('', 'FRM094_D1') !== undefined) agent.findGridFromTableName('', 'FRM094_D1').clearBlocks();

            setCtlCoCode(agent.FormTables[2].Rows[0].EIPAnnounceCocodeList, 'libEIPAnnounceCocodes', 'libEIPAnnounceCocodeList');
            setCtlCoCode(agent.FormTables[2].Rows[0].EmailAnnounceCocodeList, 'libEmailAnnounceCocodes', 'libEmailAnnounceCocodeList');

            TOPCO.lockRejectForm();
        });
    </script>
</body>
</html>
