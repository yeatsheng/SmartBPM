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
        var masterTable = "FRM094";
        var d1Table = "FRM094_D1";

        var srv = new FRM094Service(_dbSrv);

        uceFormHeader.FormName = PageLangs.Get("eform094_FormName", "公告申請表");

        using (var ee = _dbSrv.CreateExecutionEngine(Topco.DAL.Services.DB.ConnStringEnum.BPMFORMDBConnString))
        {
            #region 公告範圍
            ddlAnnounceRangeValue.XDataBind = ddlAnnounceRangeValue.GetBPMBindingString(masterTable);
            hidAnnounceRange.XDataBind = hidAnnounceRange.GetBPMBindingString(masterTable);

            hidAnnounceRange.Express = string.Format("javascript('rangeValueChange',{0})", ddlAnnounceRangeValue.XDataBind);
            hidAnnounceRange.HiddenExpress = string.Format("javascript('rangeValueChange',{0})", ddlAnnounceRangeValue.XDataBind);

            ddlAnnounceRangeValue.Items.Add(new ListItem { Text = PageLangs.Get("eform094_AnnounceRange_01", "EIP 公告"), Value = "01" });
            ddlAnnounceRangeValue.Items.Add(new ListItem { Text = PageLangs.Get("eform094_AnnounceRange_02", "Email 公告"), Value = "02" });
            ddlAnnounceRangeValue.Items.Add(new ListItem { Text = PageLangs.Get("eform094_AnnounceRange_03", "兩者皆是"), Value = "03" });
            #endregion

            #region 申請類型
            ddlAnnounceRangeClassValue.XDataBind = ddlAnnounceRangeClassValue.GetBPMBindingString(masterTable);
            hidAnnounceRangeClass.XDataBind = hidAnnounceRangeClass.GetBPMBindingString(masterTable);

            hidAnnounceRangeClass.Express = string.Format("javascript('rangeClassValueChange',{0})", ddlAnnounceRangeClassValue.XDataBind);
            hidAnnounceRangeClass.HiddenExpress = string.Format("javascript('rangeClassValueChange',{0})", ddlAnnounceRangeClassValue.XDataBind);

            ddlAnnounceRangeClassValue.Items.Add(new ListItem { Text = PageLangs.Get("eform094_AnnounceRangeClass_01", "例行性公告"), Value = "01", Selected = true });
            ddlAnnounceRangeClassValue.Items.Add(new ListItem { Text = PageLangs.Get("eform094_AnnounceRangeClass_02", "簽呈類公告"), Value = "02" });
            ddlAnnounceRangeClassValue.Items.Add(new ListItem { Text = PageLangs.Get("eform094_AnnounceRangeClass_03", "其他類公告"), Value = "03" });

            atcRoutineAnnounceDeptno.XDataBindText = atcRoutineAnnounceDeptno.GetBPMBindingString(tableName: masterTable, colName: "RoutineAnnounceDept");
            atcRoutineAnnounceDeptno.XDataBindValue = atcRoutineAnnounceDeptno.GetBPMBindingString(tableName: masterTable, colName: "RoutineAnnounceDeptno");

            atcRoutineAnnounceDeptno.Columns.Add(new AutoCompleteColumn { BaseFieldName = "DeptName", Title = PageLangs.Get("eform094_RoutineAnnounceDept_DeptName", "部門名稱"), Width = 200 });
            atcRoutineAnnounceDeptno.DataSource = srv.GetRoutineAnnounceDeptno(ee, LoginUser.CoCode);
            atcRoutineAnnounceDeptno.DataBind();
            #endregion

            #region EIP公告
            //公告部門
            ddlEIPAnnounceDeptValue.XDataBind = ddlEIPAnnounceDeptValue.GetBPMBindingString(masterTable);
            hidEIPAnnounceDept.XDataBind = hidEIPAnnounceDept.GetBPMBindingString(masterTable);

            ddlEIPAnnounceDeptValue.DataSource = srv.GetEIPAnnounceDept(ee, LoginUser.CoCode);
            ddlEIPAnnounceDeptValue.DataBind();
            //公告類別
            ddlEIPAnnounceClassValue.XDataBind = ddlEIPAnnounceClassValue.GetBPMBindingString(masterTable);
            hidEIPAnnounceClass.XDataBind = hidEIPAnnounceClass.GetBPMBindingString(masterTable);

            ddlEIPAnnounceClassValue.DataSource = srv.GetEIPAnnounceClass(ee, LoginUser.CoCode);
            ddlEIPAnnounceClassValue.DataBind();

            //公告公司別
            libEIPAnnounceCocodeList.XDataBind = libEIPAnnounceCocodeList.GetBPMBindingString(masterTable);
            libEIPAnnounceCocodes.DataSource = srv.GetEIPAnnounceCocode(LoginUser.CoCode);
            libEIPAnnounceCocodes.DataBind();

            //主旨
            txtEIPAnnounceTopic.XDataBind = txtEIPAnnounceTopic.GetBPMBindingString(masterTable);

            //內容
            txtEIPAnnounceContent.XDataBind = txtEIPAnnounceContent.GetBPMBindingString(masterTable);

            //網頁連結
            txtEIPAnnounceLinkURL.XDataBind = txtEIPAnnounceLinkURL.GetBPMBindingString(masterTable);

            //公告期限
            dtpEIPAnnounceDateS.XDataBind = dtpEIPAnnounceDateS.GetBPMBindingString(masterTable);
            dtpEIPAnnounceDateE.XDataBind = dtpEIPAnnounceDateE.GetBPMBindingString(masterTable);
            #endregion

            #region Email公告
            //公告公司別
            libEmailAnnounceCocodeList.XDataBind = libEmailAnnounceCocodeList.GetBPMBindingString(masterTable);
            libEmailAnnounceCocodes.DataSource = srv.GetEmailAnnounceCocode(ee, LoginUser.CoCode);
            libEmailAnnounceCocodes.DataBind();
            //主旨
            txtEmailAnnounceTopic.XDataBind = txtEmailAnnounceTopic.GetBPMBindingString(masterTable);
            //內容
            txtEmailAnnounceContent.XDataBind = txtEmailAnnounceContent.GetBPMBindingString(masterTable);
            #endregion
        }

        atcExcludeDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "cocode", Title = PageLangs.Get("eform094_ExcludeCoCode", "公司代號") });
        atcExcludeDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "coabbv", Title = PageLangs.Get("eform094_ExcludeCo", "公司名稱") });
        atcExcludeDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptno", Title = PageLangs.Get("eform094_ExcludeDeptNo", "部門代號") });
        atcExcludeDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = PageLangs.Get("eform094_ExcludeDept", "部門名稱") });
        atcExcludeDept.DataSource = srv.GetExcludeDeptData();
        atcExcludeDept.DataBind();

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
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform094.js?20220627001"></script>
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

                    <div class="row mt-4">
                        <div class="col-2B"><%= PageLangs.Get("eform094_label_AnnounceType","申請性質") %></div>
                        <div class="col-10" style="background: #ddd;"></div>
                        <div class="col-2Bs">
                            <span class="txt_red">*</span>
                            <%= PageLangs.Get("eform094_label_AnnounceRange","公告範圍：") %>
                        </div>
                        <div class="col-2">
                            <aspxform:XDropDownList ID="ddlAnnounceRangeValue" runat="server"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidAnnounceRange" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2Bs">
                            <span class="txt_red">*</span>
                            <%= PageLangs.Get("eform094_label_AnnounceRangeClass","申請類型：") %>
                        </div>
                        <div class="col-2">
                            <aspxform:XDropDownList ID="ddlAnnounceRangeClassValue" runat="server"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidAnnounceRangeClass" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-4">
                            <div id="divRoutineAnnounceDeptno">
                                <cc1:AutoComplete ID="atcRoutineAnnounceDeptno" runat="server" ValueField="DeptNo" TextField="Deptname"></cc1:AutoComplete>
                            </div>
                        </div>
                    </div>
                    <div class="row" id="divMail">
                        <div class="col-2B">
                            <%= PageLangs.Get("eform094_label_EmailAnnounce","Email 公告") %>
                        </div>
                        <div class="col-10" style="background: #ddd;"></div>
                        <div class="col-2Bs">
                            <span class="txt_red">*</span>
                            <%= PageLangs.Get("eform094_label_AnnounceCocodeList","公告公司別：") %>
                        </div>
                        <div class="col-4">
                            <aspxform:XListBox ID="libEmailAnnounceCocodes" runat="server" DataTextField="DisplayText" DataValueField="EmailID" SelectionMode="Multiple"></aspxform:XListBox>
                        </div>
                        <div class="col-2">
                            <button type="button" class="btn btn-secondary" onclick="addCoCodes('libEmailAnnounceCocodes','libEmailAnnounceCocodeList');">--></button>
                            <br />
                            <br />
                            <button type="button" class="btn btn-secondary" onclick="minusCoCodes('libEmailAnnounceCocodes','libEmailAnnounceCocodeList');"><--</button>
                        </div>
                        <div class="col-4">
                            <aspxform:XListBox ID="libEmailAnnounceCocodeList" runat="server" DataTextField="DisplayText" DataValueField="EmailID" SelectionMode="Multiple"></aspxform:XListBox>
                        </div>
                        <div class="col-2Bs">
                            <span class="txt_red">*</span>
                            <%= PageLangs.Get("eform094_label_AnnounceTopic","主旨：") %>
                        </div>
                        <div class="col-10">
                            <aspxform:XTextBox ID="txtEmailAnnounceTopic" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                        <div class="col-2Bs">
                            <span class="txt_red">*</span>
                            <%= PageLangs.Get("eform094_label_AnnounceContent","內容：") %>
                        </div>
                        <div class="col-10">
                            <aspxform:XTextBox ID="txtEmailAnnounceContent" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Rows="5" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row" id="divEIP">
                        <div class="col-2B"><%= PageLangs.Get("eform094_label_EIPAnnounce","EIP 公告") %></div>
                        <div class="col-10" style="background: #ddd;"></div>
                        <div class="col-2Bs">
                            <span class="txt_red">*</span>
                            <%= PageLangs.Get("eform094_label_AnnounceDeptValue","公告部門：") %>
                        </div>
                        <div class="col-4">
                            <aspxform:XDropDownList ID="ddlEIPAnnounceDeptValue" runat="server" DataTextField="NoticeDept" DataValueField="CateId"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidEIPAnnounceDept" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2Bs">
                            <span class="txt_red">*</span>
                            <%= PageLangs.Get("eform094_label_AnnounceClassValue","公告類別：") %>
                        </div>
                        <div class="col-4">
                            <aspxform:XDropDownList ID="ddlEIPAnnounceClassValue" runat="server" DataTextField="ClassName" DataValueField="ClassNameVaue"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidEIPAnnounceClass" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2Bs">
                            <span class="txt_red">*</span>
                            <%= PageLangs.Get("eform094_label_AnnounceCocodeList","公告公司別：") %>
                        </div>
                        <div class="col-4">
                            <aspxform:XListBox ID="libEIPAnnounceCocodes" runat="server" DataTextField="COABBV" DataValueField="COCODE" SelectionMode="Multiple"></aspxform:XListBox>
                        </div>
                        <div class="col-2">
                            <button type="button" class="btn btn-secondary" onclick="addCoCodes('libEIPAnnounceCocodes','libEIPAnnounceCocodeList');">--></button>
                            <br />
                            <br />
                            <button type="button" class="btn btn-secondary" onclick="minusCoCodes('libEIPAnnounceCocodes','libEIPAnnounceCocodeList');"><--</button>
                        </div>
                        <div class="col-4">
                            <aspxform:XListBox ID="libEIPAnnounceCocodeList" runat="server" DataTextField="COABBV" DataValueField="COCODE" SelectionMode="Multiple"></aspxform:XListBox>
                        </div>
                        <div class="col-2Bs"></div>
                        <div class="col-10">
                            <p class="p4-text">
                                <%= PageLangs.Get("eform094_label_AnnounceCocodeListHint","【Email公告不適用此公告公司別】") %>
                            </p>
                        </div>
                        <div class="col-2Bs">
                            <span class="txt_red">*</span>
                            <%= PageLangs.Get("eform094_label_AnnounceTopic","主旨：") %>
                        </div>
                        <div class="col-10">
                            <aspxform:XTextBox ID="txtEIPAnnounceTopic" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                        <div class="col-2Bs">
                            <span class="txt_red">*</span>
                            <%= PageLangs.Get("eform094_label_AnnounceContent","內容：") %>
                        </div>
                        <div class="col-10">
                            <aspxform:XTextBox ID="txtEIPAnnounceContent" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Rows="5" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                        <div class="col-2Bs">
                            <%= PageLangs.Get("eform094_label_AnnounceLinkURL","網頁連結：") %>
                        </div>
                        <div class="col-10">
                            <aspxform:XTextBox ID="txtEIPAnnounceLinkURL" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                        <div class="col-2Bs">
                            <span class="txt_red">*</span>
                            <%= PageLangs.Get("eform094_label_AnnounceDate","公告期限：") %>
                        </div>
                        <div class="col-10">
                            <aspxform:XDateTimePicker ID="dtpEIPAnnounceDateS" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <div class="symbol">&nbsp;~&nbsp;</div>
                            <aspxform:XDateTimePicker ID="dtpEIPAnnounceDateE" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                    </div>
                    <div class="row mb-4">
                        <div class="col-2Bs">
                            <%= PageLangs.Get("eform094_label_ExcludeDept","排除部門") %>
                        </div>
                        <div class="col-10">
                            <div class="row w-80">
                                <div class="col-10">
                                    <cc1:AutoComplete ID="atcExcludeDept" runat="server" TextField="text" ValueField="deptno" OnClientSelectedValueChanged="tempExcludeDept"></cc1:AutoComplete>
                                </div>
                                <div class="col-2">
                                    <button type="button" onclick="excludeDeptChange();"><%= PageLangs.Get("eform094_label_Add","加入") %></button>
                                </div>
                                <div class="col-12">
                                    <table xdatasource="DataSource:BPMFORMDBConnString;TableName:FRM094_D1" dynamicarea="1,1" class="w-100">
                                        <tbody>
                                            <tr>
                                                <th style="background: #f6f6f6;">#</th>
                                                <th style="background: #f6f6f6;"><%= PageLangs.Get("eform094_ExcludeCoCode", "公司代號") %></th>
                                                <th style="background: #f6f6f6;"><%= PageLangs.Get("eform094_ExcludeCo", "公司名稱") %></th>
                                                <th style="background: #f6f6f6;"><%= PageLangs.Get("eform094_ExcludeDeptNo", "部門代號") %></th>
                                                <th style="background: #f6f6f6;"><%= PageLangs.Get("eform094_ExcludeDept", "部門名稱") %></th>
                                                <th style="background: #f6f6f6;"></th>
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
                                                <td>
                                                    <a onclick="removeD1(this);" style="cursor: pointer;">
                                                        <img src="../../images/eform/trash.gif" style="border-width: 0px;">
                                                        <span style="padding-left: 2px;"><%= PageLangs.Get("eform094_Delete", "刪除") %></span>
                                                    </a>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" />
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" />
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" />

                    <uc3:UcHint runat="server" ID="UcHint" />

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

            var rows = agent.FormTablesByName['FRM094_D1'].Rows;
            if (rows.length === 0) agent.findGridFromTableName('', 'FRM094_D1').clearBlocks();

            TOPCO.FnBeforeDraft = function (data) {
                TOPCO.tempData = data;

                if (!validation(data)) {
                    return false;
                }
                return true;
            }

            TOPCO.FnBeforeSubmit = function (data) {

                TOPCO.tempData = data;

                if (!validation(data)) return false;

                TOPCO.showLoading();
                $.ajax({
                    type: 'Post',
                    url: '../../Handlers/eForm094.ashx?method=DoTransaction',
                    async: false,
                    data: JSON.stringify(data['FormData']),
                    success: function (result) {

                        try {
                            var data = JSON.parse(result);

                            //將要寫入的資料補充進去
                            TOPCO.setFormValue('APP_EFORM_COMMON', 'BPstation', data.BPstation);
                            TOPCO.setFormValue('APP_EFORM_COMMON', 'DestinationUser', data.DestinationUser);

                        } catch (e) {
                            return false;
                        }

                        TOPCO.showLoading(false);
                    },
                    error: function (jqXHR, textStatus, errorThrown) {
                        TOPCO.showLoading(false);
                        return false;
                    }
                });

                return true;
            }

            TOPCO.FnsReady.push(function () {
                setCtlCoCode(agent.FormTables[2].Rows[0].EIPAnnounceCocodeList, 'libEIPAnnounceCocodes', 'libEIPAnnounceCocodeList');
                setCtlCoCode(agent.FormTables[2].Rows[0].EmailAnnounceCocodeList, 'libEmailAnnounceCocodes', 'libEmailAnnounceCocodeList');
            });
        });
    </script>
</body>
</html>
