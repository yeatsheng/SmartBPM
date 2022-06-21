<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/eform094/UcHint.ascx" TagPrefix="uc3" TagName="UcHint" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var BindDB = "BPMFORMDBConnString";
        var BindTable = "FRM094";

        uceFormHeader.FormName = PageLangs.Get("eform094_FormName", "公告申請表");
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220503001"></script>
    <script src="../../scripts/eForm/eform094.js"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle=""></uc3:uceFormApplyInfoHR>

                    <div class="row mt-4">
                        <div class="col-2B"><%= PageLangs.Get("eform094_label_AnnounceType","申請性質") %></div>
                        <div class="col-10" style="background: #ddd;"></div>
                        <div class="col-2">
                            <%= PageLangs.Get("eform094_label_AnnounceRange","公告範圍：") %>
                        </div>
                        <div class="col-2">
                            <aspxform:XDropDownList ID="ddlAnnounceRangeValue" runat="server"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidAnnounceRange" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2">
                            <%= PageLangs.Get("eform094_label_AnnounceRange","申請類型：") %>
                        </div>
                        <div class="col-2">
                            <aspxform:XDropDownList ID="ddlAnnounceRangeClassValue" runat="server"></aspxform:XDropDownList>
                        </div>
                        <div class="col-4">
                            <cc1:AutoComplete ID="atcRoutineAnnounceDeptno" runat="server"></cc1:AutoComplete>
                        </div>
                    </div>
                    <div class="row" id="divEIP">
                        <div class="col-2B"><%= PageLangs.Get("eform094_label_EIPAnnounce","EIP 公告") %></div>
                        <div class="col-10" style="background: #ddd;"></div>
                        <div class="col-2">
                            <%= PageLangs.Get("eform094_label_AnnounceDeptValue","公告部門：") %>
                        </div>
                        <div class="col-4">
                            <aspxform:XDropDownList ID="ddlEIPAnnounceDeptValue" runat="server"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="txtEIPAnnounceDept" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2">
                            <%= PageLangs.Get("eform094_label_AnnounceClassValue","公告類別：") %>
                        </div>
                        <div class="col-4">
                            <aspxform:XDropDownList ID="ddlEIPAnnounceClassValue" runat="server"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="txtEIPAnnounceClass" runat="server" HiddenInput="true"></aspxform:XTextBox>

                        </div>
                        <div class="col-2">
                            <%= PageLangs.Get("eform094_label_AnnounceCocodeList","公告公司別：") %>
                        </div>
                        <div class="col-10">
                            <p class="p4-text">
                                <%= PageLangs.Get("eform094_label_AnnounceCocodeListHint","【Email 公告 不適用此公告公司別】") %>
                            </p>
                        </div>
                        <div class="col-2"></div>
                        <div class="col-4">
                            <aspxform:XListBox ID="libEIPAnnounceCocodes" runat="server"></aspxform:XListBox>
                        </div>
                        <div class="col-2">
                            <button type="button">--></button>
                            <br />
                            <br />
                            <button type="button"><--</button>
                        </div>
                        <div class="col-4">
                            <aspxform:XListBox ID="libEIPAnnounceCocodeList" runat="server"></aspxform:XListBox>
                        </div>
                        <div class="col-2">
                            <%= PageLangs.Get("eform094_label_AnnounceTopic","主旨：") %>
                        </div>
                        <div class="col-10">
                            <aspxform:XTextBox ID="txtEIPAnnounceTopic" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                        <div class="col-2">
                            <%= PageLangs.Get("eform094_label_AnnounceContent","內容：") %>
                        </div>
                        <div class="col-10">
                            <aspxform:XTextBox ID="txtEIPAnnounceContent" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Rows="5" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                        <div class="col-2">
                            <%= PageLangs.Get("eform094_label_AnnounceLinkURL","網頁連結：") %>
                        </div>
                        <div class="col-10">
                            <aspxform:XTextBox ID="txtEIPAnnounceLinkURL" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                        <div class="col-2">
                            <%= PageLangs.Get("eform094_label_AnnounceDate","公告期限：") %>
                        </div>
                        <div class="col-10">
                            <aspxform:XDateTimePicker ID="dtpEIPAnnounceDateS" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <div class="symbol">&nbsp;~&nbsp;</div>
                            <aspxform:XDateTimePicker ID="dtpEIPAnnounceDateE" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                    </div>
                    <div class="row mb-4" id="divMail">
                        <div class="col-2B"><%= PageLangs.Get("eform094_label_EmailAnnounce","Email 公告") %></div>
                        <div class="col-10" style="background: #ddd;"></div>
                        <div class="col-2">
                            <%= PageLangs.Get("eform094_label_AnnounceCocodeList","公告公司別：") %>
                        </div>
                        <div class="col-10"></div>
                        <div class="col-2"></div>
                        <div class="col-4">
                            <aspxform:XListBox ID="libEmailAnnounceCocodes" runat="server"></aspxform:XListBox>
                        </div>
                        <div class="col-2">
                            <button type="button">--></button>
                            <br />
                            <br />
                            <button type="button"><--</button>
                        </div>
                        <div class="col-4">
                            <aspxform:XListBox ID="libEmailAnnounceCocodeList" runat="server"></aspxform:XListBox>
                        </div>
                        <div class="col-2">
                            <%= PageLangs.Get("eform094_label_AnnounceTopic","主旨：") %>
                        </div>
                        <div class="col-10">
                            <aspxform:XTextBox ID="txtEmailAnnounceTopic" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                        <div class="col-2">
                            <%= PageLangs.Get("eform094_label_AnnounceContent","內容：") %>
                        </div>
                        <div class="col-10">
                            <aspxform:XTextBox ID="txtEmailAnnounceContent" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Rows="5" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>

                    <h2></h2>
                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" />
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" />
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" />

                    <uc3:UcHint runat="server" ID="UcHint" />

                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                    <uc3:uceFormApply ID="uceFormApply" runat="server" />
                </div>
            </section>
            <footer>
                footer
            </footer>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>

</body>
</html>
