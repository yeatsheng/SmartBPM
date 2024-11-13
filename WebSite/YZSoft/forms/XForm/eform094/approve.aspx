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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var formData = GetFormData<Form094Data>();
        var masterTable = "FRM094";
        var d1Table = "FRM094_D1";
        var bpStation = GetBPstation();
        hidBpStation.Value = GetBPstation();
        var srv = new FRM094Service(_dbSrv);

        divPreviewMail.Visible = bpStation == "B";

        uceFormHeader.FormName = PageLangs.Get("eform094_FormName", "公告申請表");

        if (formData.FRM094.AnnounceRangeValue == "02") {
            divExcludeDept.Visible = false;
        }

        //公告範圍
        lblAnnounceRange.XDataBind = lblAnnounceRange.GetBPMBindingString(masterTable);
        hidAnnounceRangeValue.XDataBind = hidAnnounceRangeValue.GetBPMBindingString(masterTable);
        //hidAnnounceRange.Express = string.Format("javascript('rangeValueChange',{0})", ddlAnnounceRangeValue.XDataBind);

        var val33 = hidAnnounceRangeValue.Text;

        //申請類型
        lblAnnounceRangeClass.XDataBind = lblAnnounceRangeClass.GetBPMBindingString(masterTable);
        lblRoutineAnnounceDept.XDataBind = lblRoutineAnnounceDept.GetBPMBindingString(masterTable);
        hidRoutineAnnounceDeptno.XDataBind = hidRoutineAnnounceDeptno.GetBPMBindingString(masterTable);
        #region EIP公告
        //公告部門
        lblEIPAnnounceDept.XDataBind = lblEIPAnnounceDept.GetBPMBindingString(masterTable);
        hidEIPAnnounceDeptValue.XDataBind = hidEIPAnnounceDeptValue.GetBPMBindingString(masterTable);
        //公告類別
        lblEIPAnnounceClass.XDataBind = lblEIPAnnounceClass.GetBPMBindingString(masterTable);
        hidEIPAnnounceClassValue.XDataBind = hidEIPAnnounceClassValue.GetBPMBindingString(masterTable);

        //公告公司別
        hidEIPAnnounceCocodeList.XDataBind = hidEIPAnnounceCocodeList.GetBPMBindingString(masterTable);
        hidEIPAnnounceCocodeList.HiddenExpress = string.Format("javascript('zoneInit',{0})", hidEIPAnnounceCocodeList.XDataBind);
        ddlEIPAnnounceCocodes.DataSource = srv.GetEIPAnnounceCocode(LoginUser.CoCode);
        ddlEIPAnnounceCocodes.DataBind();

        //主旨
        lblEIPAnnounceTopic.XDataBind = lblEIPAnnounceTopic.GetBPMBindingString(masterTable);

        //內容
        uctEIPAnnounceContent.XDataBind = uctEIPAnnounceContent.GetBPMBindingString(masterTable);

        //網頁連結
        lblEIPAnnounceLinkURL.XDataBind = lblEIPAnnounceLinkURL.GetBPMBindingString(masterTable);

        //公告期限
        hidEIPAnnounceDateS.XDataBind = hidEIPAnnounceDateS.GetBPMBindingString(masterTable);

        hidEIPAnnounceDateE.XDataBind = hidEIPAnnounceDateE.GetBPMBindingString(masterTable);
        hidEIPAnnounceDateE.HiddenExpress = string.Format("javascript('genDateLabel',{0})", hidEIPAnnounceDateE.XDataBind);
        #endregion

        #region Email公告
        //公告公司別
        hidEmailAnnounceCocodeList.XDataBind = hidEmailAnnounceCocodeList.GetBPMBindingString(masterTable);
        hidEmailAnnounceCocodeList.HiddenExpress = string.Format("javascript('zoneInit',{0})", hidEmailAnnounceCocodeList.XDataBind);
        //主旨
        lblEmailAnnounceTopic.XDataBind = lblEmailAnnounceTopic.GetBPMBindingString(masterTable);
        //內容
        uctEmailAnnounceContent.XDataBind = uctEmailAnnounceContent.GetBPMBindingString(masterTable);

        using (var ee = _dbSrv.CreateExecutionEngine(Topco.DAL.Services.DB.ConnStringEnum.BPMFORMDBConnString))
        {
            ddlEmailAnnounceCocodeList.DataSource = srv.GetEmailAnnounceCocode(ee, LoginUser.CoCode);
            ddlEmailAnnounceCocodeList.DataBind();
        }
        #endregion

        tableD1.SetGridAttr(d1Table);
        lblExcludeCoCode.XDataBind = lblExcludeCoCode.GetBPMBindingString(d1Table);
        lblExcludeCo.XDataBind = lblExcludeCo.GetBPMBindingString(d1Table);
        lblExcludeDeptNo.XDataBind = lblExcludeDeptNo.GetBPMBindingString(d1Table);
        lblExcludeDept.XDataBind = lblExcludeDept.GetBPMBindingString(d1Table);
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform094.js?20240920015"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>

                    <div class="row TBborder mt-4">
                        <div class="col-12 Title bg-gray"><%= PageLangs.Get("eform094_label_AnnounceType","申請性質") %></div>
                        <div class="col-2 Title bg-light-gray">
                            <%= PageLangs.Get("eform094_label_AnnounceRange","公告範圍") %>
                        </div>
                        <div class="col-2 ContentB">
                            <aspxform:XLabel ID="lblAnnounceRange" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidAnnounceRangeValue" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-light-gray">

                            <%= PageLangs.Get("eform094_label_AnnounceRangeClass","申請類型") %>
                        </div>
                        <div class="col-6 ContentB">
                            <aspxform:XLabel ID="lblAnnounceRangeClass" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblRoutineAnnounceDept" runat="server"></aspxform:XLabel>
                        </div>
                        <aspxform:XTextBox ID="hidRoutineAnnounceDeptno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        
                    </div>
                    <div class="row TBborder" id="divMail" style="display: none;">
                        <div class="col-12 Title bg-gray">
                            <%= PageLangs.Get("eform094_label_EmailAnnounce","Email 公告") %>
                        </div>
                        <div class="col-2 Title bg-light-gray">
                            <%= PageLangs.Get("eform094_label_AnnounceCocodeList","公告公司別") %>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="hidEmailAnnounceCocodeList" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XDropDownList ID="ddlEmailAnnounceCocodeList" runat="server" CssClass="d-none" DataTextField="DisplayText" DataValueField="EmailID"></aspxform:XDropDownList>
                        </div>
                        <div class="col-2 Title bg-light-gray">

                            <%= PageLangs.Get("eform094_label_AnnounceTopic","主旨") %>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblEmailAnnounceTopic" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-light-gray">

                            <%= PageLangs.Get("eform094_label_AnnounceContent","內容") %>
                        </div>
                        <div class="col-10 ContentB">
                            <%--<aspxform:XLabel ID="lblEmailAnnounceContent" runat="server"></aspxform:XLabel>--%>
                            <uc3:ucHtmlText ID="uctEmailAnnounceContent" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder" id="divEIP" style="display: none;">
                        <div class="col-12 Title bg-gray"><%= PageLangs.Get("eform094_label_EIPAnnounce","EIP 公告") %></div>
                        <div class="col-2 Title bg-light-gray">
                            <%= PageLangs.Get("eform094_label_AnnounceDeptValue","公告部門") %>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblEIPAnnounceDept" runat="server"></aspxform:XLabel>
                        </div>
                        <aspxform:XTextBox ID="hidEIPAnnounceDeptValue" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        
                        <div class="col-2 Title bg-light-gray">

                            <%= PageLangs.Get("eform094_label_AnnounceClassValue","公告類別") %>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblEIPAnnounceClass" runat="server" HiddenInput="true"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidEIPAnnounceClassValue" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-light-gray">

                            <%= PageLangs.Get("eform094_label_AnnounceCocodeList","公告公司別") %>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="hidEIPAnnounceCocodeList" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XDropDownList ID="ddlEIPAnnounceCocodes" runat="server" DataTextField="COABBV" DataValueField="COCODE" CssClass="d-none"></aspxform:XDropDownList>
                        </div>
                        <div class="col-2 Title bg-light-gray">

                            <%= PageLangs.Get("eform094_label_AnnounceTopic","主旨") %>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblEIPAnnounceTopic" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-light-gray">

                            <%= PageLangs.Get("eform094_label_AnnounceContent","內容") %>
                        </div>
                        <div class="col-10 ContentB">
                            <%--<aspxform:XLabel ID="lblEIPAnnounceContent" runat="server"></aspxform:XLabel>--%>
                            <uc3:ucHtmlText ID="uctEIPAnnounceContent" runat="server" />
                        </div>
                        <div class="col-2 Title bg-light-gray">
                            <%= PageLangs.Get("eform094_label_AnnounceLinkURL","網頁連結") %>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblEIPAnnounceLinkURL" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-light-gray">
                            <%= PageLangs.Get("eform094_label_AnnounceDate","公告期限") %>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="hidEIPAnnounceDateS" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidEIPAnnounceDateE" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder" id="divPreviewMail" runat="server">
                        <div class="col-12 text-start">
                            <a href="MailPreview.aspx" id="hrefPreviewMail" target="_blank"><%= PageLangs.Get("eform094_label_PreviewMail","預覽郵件") %></a>
                        </div>
                    </div>
                    <div class="row TBborder mb-4" runat="server" id="divExcludeDept">
                        <div class="col-2 Title bg-light-gray">
                            <%= PageLangs.Get("eform094_label_ExcludeDept","排除部門") %>
                        </div>
                        <div class="col-10 ContentB">
                            <div class="row TBborder w-100">
                                <div class="col-12">
                                    <table id="tableD1" runat="server" class="w-100">
                                        <tbody>
                                            <tr>
                                                <th style="background: #f6f6f6;">#</th>
                                                <th style="background: #f6f6f6;"><%= PageLangs.Get("eform094_ExcludeCoCode", "公司代號") %></th>
                                                <th style="background: #f6f6f6;"><%= PageLangs.Get("eform094_ExcludeCo", "公司名稱") %></th>
                                                <th style="background: #f6f6f6;"><%= PageLangs.Get("eform094_ExcludeDeptNo", "部門代號") %></th>
                                                <th style="background: #f6f6f6;"><%= PageLangs.Get("eform094_ExcludeDept", "部門名稱") %></th>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                                </td>
                                                <td>
                                                    <aspxform:XLabel ID="lblExcludeCoCode" runat="server"></aspxform:XLabel>
                                                </td>
                                                <td>
                                                    <aspxform:XLabel ID="lblExcludeCo" runat="server"></aspxform:XLabel>
                                                </td>
                                                <td>
                                                    <aspxform:XLabel ID="lblExcludeDeptNo" runat="server"></aspxform:XLabel>
                                                </td>
                                                <td>
                                                    <aspxform:XLabel ID="lblExcludeDept" runat="server"></aspxform:XLabel>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true" />
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" />
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true" />
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                    <uc3:uceFormComment ID="uceFormComment" runat="server" />

                    <uc3:UcHint runat="server" ID="UcHint" />
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                    <uc3:uceFormApply ID="uceFormApply" runat="server" />
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
    <script type="text/javascript">
        $(document).ready(function () {
            /*validateMsg = undefined;*/
            validateMsg = {
                Notice2Value: '<%= PageLangs.Get("eform094_Notice2Value","公告期限") %>',
            };
            valueText = {
                titleFolioText: '<%= PageLangs.Get("eform094_titleFolioText", "公告申請表 ")%>',
            };
            TOPCO.FnBeforeSubmit = function (data) {
                //return doTransaction(data);
                return ApproveTransaction(data);
                
                
            }
        });
        TOPCO.FnsReady.push(function () {
            var rows = agent.FormTablesByName['FRM094_D1'].Rows;
            var grid = agent.findGridFromTableName('', 'FRM094_D1');
            if (rows.length === 0 && grid !== undefined) grid.clearBlocks();

           
            var $hrefPreviewMail = $('#hrefPreviewMail');
            if ($hrefPreviewMail.length != 0) {
                $hrefPreviewMail.attr('href', $hrefPreviewMail.attr('href') + location.search);
            }

        });
    </script>
</body>
</html>
