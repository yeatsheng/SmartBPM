<%@ Page Language="C#" Inherits="BaseForm" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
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
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    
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
                    <div class="mt-4">
                    <!-- 各表單內容 -->
                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
                        </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>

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
        <script type="text/javascript">
            $(document).ready(function () {
                //必填欄位
                validateMsg = {
                    atcFromValue: '<%= PageLangs.Get("eform112_validate_atcFrom","請選擇寄信人") %>',
                atcToIDValue: '<%= PageLangs.Get("eform112_validate_atcToID","請選擇收信人") %>',
                ddlFromLocationValue: '<%= PageLangs.Get("eform112_validate_ddlFromLocation","請選擇寄信人所在地") %>',
                ddlToLocationValue: '<%= PageLangs.Get("eform112_validate_ddlToLocation","請選擇收信人所在地") %>',

                txtPiecesValue: '<%= PageLangs.Get("eform112_validate_txtPieces","件數未填") %>',
                noFromLocation: '<%= PageLangs.Get("eform112_validate_noFromLocation","請選擇寄信人所在地") %>',
                noToLocation: '<%= PageLangs.Get("eform112_validate_noToLocation","請選擇收信人所在地") %>',

                NOFromLocationValue: '<%= PageLangs.Get("eform112_validate_NOFromLocation","測試看看沒選寄信地址") %>',
                <%--DropDownList(029方法)
                noSystemName: '<%=string.Format(PageLangs.Get("EForm_Msg_PleaseSelect", "請選擇{0}!"), PageLangs.Get("EForm029_SystemName", "系統名稱"))%>',--%>

                };
            });

            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
            }

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
            }

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
            });
        </script>
    </form>
</body>
</html>
