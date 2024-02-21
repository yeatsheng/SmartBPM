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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/eform022/UcAtcAsNo.ascx" TagPrefix="uc3" TagName="UcAtcAsNo" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/eform022/UcAtcNewKeepUser.ascx" TagPrefix="uc3" TagName="UcAtcNewKeepUser" %>

<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM022";
        var d1Table = "FRM022_D1";
        var srv = new FRM022Service(_dbSrv);

        var formData = GetFormData<Form022Data>();
        string CoCode = LoginUser.CoCode;
       
        uceFormHeader.FormName = PageLangs.Get("eform022_FormName", "資產異動簽呈");
        hidFormName.Value = PageLangs.Get("eform022_FormName", "資產異動簽呈");
        lblApplyTypeTitle.Text = PageLangs.Get("eform022_lblApplyTypeTitle", "申請類別");
        System.Data.DataTable dtApplyType = srv.GetApplyType(CoCode);
        var FileID = "202402/022V1.xlsx";
        var FileName = "資產匯入範例.xlsx";
        var preSiteURL = new Topco.DAL.ConfigService().GetSetting("PreSiteURL");
        var url = string.Format("{0}/CommonApi/api/SharedFile?FileId={1}&type=bpm&FileName={2}", preSiteURL, FileID, FileName);
        hidPreSiteURL.Value = preSiteURL;
        downloadXLS.HRef = url;

        foreach (System.Data.DataRow row in dtApplyType.Rows)
        {
            row["ApplyTypeName"] = PageLangs.Get(row["TitleKey"].ToString(), row["ApplyTypeName"].ToString());
        }
        ddlApplyType.DataSource = dtApplyType;
        ddlApplyType.DataValueField = "ApplyType";
        ddlApplyType.DataTextField = "ApplyTypeName";
        ddlApplyType.DataBind();
        ddlApplyType.Items.Insert(0, new ListItem("", ""));

        ddlApplyType.XDataBind = ddlApplyType.GetBPMBindingString(masterTable);
        hidApplyTypeName.XDataBind = hidApplyTypeName.GetBPMBindingString(masterTable);
        hidApplyTypeName.HiddenExpress = string.Format("javascript('ApplyTypeValueChange',{0})", ddlApplyType.XDataBind);

        lblTopicTitle.Text = PageLangs.Get("eform022_lblTopicTitle", "主旨");
        txtTopic.XDataBind = txtTopic.GetBPMBindingString(masterTable);
        lblContentTitle.Text = PageLangs.Get("eform022_lblContentTitle", "說明");
        txtContent.XDataBind = txtContent.GetBPMBindingString(masterTable);

        hidApplyEmpPraCoCode.XDataBind = hidApplyEmpPraCoCode.GetBPMBindingString(masterTable);
        hidApplyEmpPraCoCode.Text = LoginUser.Practice_Cocode;

        //明細表
        //綁定明細表
        tableD1.SetGridAttr(d1Table);
        UcAtcAsNoInfo.CoCode = CoCode;
        txtAsNo.XDataBind = txtAsNo.GetBPMBindingString(d1Table);

        lblAsNoTitle.Text = PageLangs.Get("eform022_lblAsNoTitle", "資產編號");

        lblAsTypeTitle.Text = PageLangs.Get("eform022_lblAsTypeTitle", "資產類別");
        ddlAsType.XDataBind = ddlAsType.GetBPMBindingString(d1Table);
        hidAsTypeName.XDataBind = hidAsTypeName.GetBPMBindingString(d1Table);
        ddlAsType.Items.Add(new ListItem("", ""));
        ddlAsType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform022_ddlAsType_{0}", "A"), "A類 – 固定資產"), "A"));
        ddlAsType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform022_ddlAsType_{0}", "B"), "B類 – 一般資產"), "B"));
        ddlAsType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform022_ddlAsType_{0}", "C"), "C類 – 租賃資產"), "C"));
        hidAsTypeName.HiddenExpress = string.Format("javascript('AsTypeValueChange',{0})", ddlAsType.XDataBind);



        lblAsDescTitle.Text = PageLangs.Get("eform022_lblAsDescTitle", "資產名稱");
        txtAsDesc.XDataBind = txtAsDesc.GetBPMBindingString(d1Table);

        lblLeeamtTitle.Text = PageLangs.Get("eform022_lblLeeamtTitle", "殘值");
        txtLeeamt.XDataBind = txtLeeamt.GetBPMBindingString(d1Table);

        lblGetDateTitle.Text = PageLangs.Get("eform022_lblGetDateTitle", "取得日期");
        dtpGetDate.XDataBind = dtpGetDate.GetBPMBindingString(d1Table);


        lblKeepUserTitle.Text = PageLangs.Get("eform022_lblKeepUserTitle", "原管理人");
        txtKeepUser.XDataBind = txtKeepUser.GetBPMBindingString(d1Table);
        txtKeepUserName.XDataBind = txtKeepUserName.GetBPMBindingString(d1Table);
        hidChangedKeepUser.XDataBind = hidChangedKeepUser.GetBPMBindingString(d1Table);

        lblStorageTitle.Text = PageLangs.Get("eform022_lblStorageTitle", "原存放地點");
        txtStorage.XDataBind = txtStorage.GetBPMBindingString(d1Table);

        lblNewKeepUserTitle.Text = PageLangs.Get("eform022_lblNewKeepUserTitle", "新管理人");
        hidNewKeepUser.XDataBind = hidNewKeepUser.GetBPMBindingString(d1Table);
        hidNewKeepUserName.XDataBind = hidNewKeepUserName.GetBPMBindingString(d1Table);

        lblNewStorageTitle.Text = PageLangs.Get("eform022_lblNewStorageTitle", "新存放地點");
        txtNewStorage.XDataBind = txtNewStorage.GetBPMBindingString(d1Table);

        lblContentTitleD1.Text = PageLangs.Get("eform022_lblContentTitleD1", "其他說明");
        tx1Content.XDataBind = tx1Content.GetBPMBindingString(d1Table);

        UcAtcNewKeepUserInfo.DataBind();

        System.Data.DataTable dt = srv.GetTT_CocodeScope(CoCode);
        string IsTTType = "";
        foreach (System.Data.DataRow row in dt.Rows)
        {
            IsTTType = row["IsOnTT"].ToString();
        }

        hidTTType.Value = IsTTType;

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
        }
        //if (Array.IndexOf(new string[] { "F" }, GetBPstation()) != -1)
        //{

        //}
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
    <%--<script src="../../scripts/eForm/Base.min.js?20220624001"></script>--%>
    <script src="../../scripts/eForm/Base.js?20220624001"></script>
    <script src="../../scripts/eForm/eform022.js?20231204025"></script>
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
                    <!-- 各表單內容 -->

                    <div class="mt-4">
                        <aspxform:XTextBox ID="hidApplyEmpPraCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <%--申請類別--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblApplyTypeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="ddlApplyType" runat="server" CssClass="w-50">
                                </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidApplyTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--主旨--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblTopicTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtTopic" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                        <%--說明--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblContentTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtContent" runat="server" Rows="3" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>
                    <%--資細目說明--%>
                    <div class="mt-4 mb-4">

                        <%--明細表--%>
                        <table class="table table-bordered " id="tableD1" runat="server" style="width: 100%; margin-top: -1px">
                            <thead>
                                <tr class=" col-2 bg-gray ">
                                    <td class="d-none" style="width: 100px;" id="thGnoA" runat="server"></td>
                                    <td colspan="6" class="text-left" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <div class="d-flex bd-highlight">
                                            <div class="flex-grow-1 bd-highlight align-self-center">
                                                <span id="lblD1Title2" class="pt-1 pb-1">
                                                    <%=PageLangs.Get("eform022_lblD1Title2", "資產細目說明")%> (<font id="lblD1Title1" class="text-primary blue"><%=PageLangs.Get("eform022_lblD1Title1", "細目資料請洽行政")%></font>)
                                                </span>
                                            </div>
                                            <div class="bd-highlight align-self-center">
                                                <a href="url" runat="server" id="downloadXLS"><%= PageLangs.Get("eform022_downloadXLS","資產匯入範例下載") %></a>
                                            </div>
                                            <%--    <div class="bd-highlight align-self-center">
                                                <aspxform:XExcelDataImportButton ID="XExcelDataImportButton2" runat="server" Text="匯入"
                                                    Width="78px"
                                                    ColumnCount="2" XClass="YZSoft.Forms.Field.ExcelDataImportButton" PopupWndWidth="-1" PopupWndHeight="-1" UseSubmitBehavior="False"
                                                    Height="45px"
                                                    DataMap="A->BPMFORMDBConnString:FRM022_D1.AsNo;"></aspxform:XExcelDataImportButton>
                                            </div>--%>
                                            <div class="bd-highlight align-self-center">
                                                <input type="file" multiple="" title="upload" id="fileUpload">
                                                <%--<input type="button" value="<%= PageLangs.Get("eform022_upload","匯入") %>" onclick="uploadExcel();" class="btn btn-secondary p-2" />--%>
                                                <button type="button" class="btn btn-secondary" onclick="uploadExcel();"><%=PageLangs.Get("eform022_upload", "匯入")%></button>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr id="trD1" name="trD1">
                                    <td class="TBborder bg-yellow col-auto align-middle Border-right-0 d-none" name="divGno" style="width: 50px; margin-top: -1px" id="divGno">
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                    </td>
                                    <td class="col-11 p-0">
                                        <%--資產編號--%>
                                        <div class="row TBborder" runat="server">
                                            <div class="col-2 Title bg-gray">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblAsNoTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-10 d-flex flex-wrap ContentB">
                                                <div id="divAtcAsNoData" class="d-flex justify-content-start align-items-center pl-0 mr-2  w-45 " style="margin-top: 1px; margin-bottom: 1px">
                                                    <%-- <div class=" d-flex align-items-center">--%>
                                                    <uc3:UcAtcAsNo runat="server" ID="UcAtcAsNoInfo" />
                                                    <%--</div>--%>
                                                </div>
                                                <div class="d-flex justify-content-start">
                                                    <div class="d-flex align-items-center mr-2">
                                                        <input class="form-check-input m-0" type="checkbox" value="1" name="chkCheckNoAsNo" onclick="GetCheckNoAsNo(this)">
                                                        <label class="form-check-label ml-4" for="chkCheckNoAsNo">
                                                            <%= PageLangs.Get("eform022_chkCheckNoAsNo","查無資產編號") %>
                                                        </label>
                                                    </div>
                                                    <aspxform:XTextBox ID="txtAsNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-50"></aspxform:XTextBox>
                                                </div>
                                            </div>
                                        </div>
                                        <%--資產類別、資產名稱--%>
                                        <div class="row TBborder" runat="server" id="divAccountName">
                                            <%--資產類別--%>
                                            <div class="col-2 Title bg-gray ">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblAsTypeTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XDropDownList ID="ddlAsType" runat="server" CssClass="w-100">
                                                </aspxform:XDropDownList>
                                                <aspxform:XTextBox ID="hidAsTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                            <%--資產名稱--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblAsDescTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XTextBox ID="txtAsDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--殘值、取得日期--%>
                                        <div class="row TBborder" runat="server" id="div1">
                                            <%--殘值--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblLeeamtTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XTextBox ID="txtLeeamt" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" MaxLength="9"></aspxform:XTextBox>
                                            </div>
                                            <%--取得日期--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblGetDateTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XDateTimePicker ID="dtpGetDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                            </div>
                                        </div>
                                        <%--原管理人、原存放地點--%>
                                        <div class="row TBborder" runat="server" id="div2">
                                            <%--原管理人--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblKeepUserTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XTextBox ID="txtKeepUserInfo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidChangedKeepUser" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="txtKeepUser" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="txtKeepUserName" runat="server" HiddenInput="true"></aspxform:XTextBox>

                                            </div>
                                            <%--原存放地點--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblStorageTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XTextBox ID="txtStorage" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--新管理人、新原存放地點--%>
                                        <div class="row TBborder d-none" runat="server" name="divNewKeepUser">
                                            <%--新管理人--%>
                                            <div class="col-2 Title bg-gray ">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblNewKeepUserTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <div id="divAtcNewKeepUserData" class="d-flex justify-content-start align-items-center pl-0 mr-2  w-45">
                                                    <%-- <div class=" d-flex align-items-center">--%>
                                                    <uc3:UcAtcNewKeepUser runat="server" ID="UcAtcNewKeepUserInfo" />
                                                    <%--</div>--%>
                                                </div>
                                                <%--<aspxform:XTextBox ID="hidNewKeepUser" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                                <aspxform:XTextBox ID="hidNewKeepUser" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidNewKeepUserName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                            <%--新存放地點--%>
                                            <div class="col-2 Title bg-gray ">
                                                <span class="font-red">*</span>
                                                <aspxform:XLabel ID="lblNewStorageTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XTextBox ID="txtNewStorage" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--其他說明--%>
                                        <div class="row TBborder" runat="server">
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblContentTitleD1" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-10 ContentB">
                                                <aspxform:XTextBox ID="tx1Content" runat="server" Rows="2" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>

                                    </td>
                                    <td class=" col-1 align-middle d-none" id="divDel" name="divDel" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <button id="btnDel" name="btnDel" type="button" class="btn btn-danger" onclick="delD1Row(this);"><%=PageLangs.Get("eform022_D1DelItem", "刪除")%></button>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                                <tr>
                                    <td class="tg-0pky" colspan="3" style="border: 1px solid #b6b6b6 !important">
                                        <button type="button" class="btn btn-secondary" onclick="addD1Row()"><%=PageLangs.Get("eform022_D1AddItem", "加入項目")%></button>
                                    </td>
                                </tr>
                            </tfoot>
                        </table>


                    </div>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                    <%--<uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>--%>
                    <div class="mb-4"></div>
                    <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidFormName" runat="server">
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidTTType" runat="server">
                <input type="hidden" id="hidPreSiteURL" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <style>
            /*避免部分格線異常(雙欄、下拉選單)*/
            .TBborder {
                margin-top: -1px !important;
            }

            .tbAuto {
                height: 38.6px !important;
                padding-left: 0.4rem !important
            }

            input:disabled {
                opacity: 0.5;
            }
        </style>

        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return applyDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return applyDoTransaction(data);
            }

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                TOPCO.lockRejectForm();
                validateMsg = {
                    ddlApplyTypeValue: '<%= PageLangs.Get("eform022_validate_ddlApplyType", "申請類別為必填！") %>',
                    txtTopicValue: '<%= PageLangs.Get("eform022_validate_txtTopic", "主旨為必填！") %>',

                    txtContentValue: '<%= PageLangs.Get("eform022_validate_txtContent", "說明為必填！") %>',

                    atcAsNoTitleValue: '<%= PageLangs.Get("eform022_validate_atcAsNoTitleValue", "資產編號為必填！") %>',
                    ddlAsTypeValue: '<%= PageLangs.Get("eform022_validate_ddlAsTypeValue", "資產類別為必填！") %>',

                    txtLeeamtIsNaNValue: '<%= PageLangs.Get("eform022_validate_txtLeeamtIsNaN", "殘值需為整數！") %>',
                    txtLeeamtValue: '<%= PageLangs.Get("eform022_validate_txtLeeamt", "整數只支援9位數！") %>',

                    atcNewKeepUserValue: '<%= PageLangs.Get("eform022_validate_atcNewKeepUser", "新管理人為必填！") %>',
                    txtNewStorageValue: '<%= PageLangs.Get("eform022_validate_txtNewStorage", "新存放地點為必填！") %>',

                    D1Error1_1Value: '<%= PageLangs.Get("eform022_validate_D1Error1_1Value", "第") %>',
                    D1Error1_2_1Value: '<%= PageLangs.Get("eform022_validate_D1Error1_2_1Value", "資產類別已重複！") %>',
                    D1Error1_2_2Value: '<%= PageLangs.Get("eform022_validate_D1Error1_2_2Value", "編號已重複！") %>',
                    D1Error1_3Value: '<%= PageLangs.Get("eform022_validate_D1Error1_3Value", "請將附加檔案裡的資產類別加入至資產細目！") %>',

                    D1Error2Value: '<%= PageLangs.Get("eform022_validate_D1Error2Value", "請選擇會簽資產新保管者！") %>',
                    D1Error3Value: '<%= PageLangs.Get("eform022_validate_D1Error3Value", "需提供報廢前之照片給會計承辦人員向國稅局申請報備！") %>',
                    D1Error4Value: '<%= PageLangs.Get("eform022_validate_D1Error4Value", "是否有收到報廢前照片，是否已向國稅局申請報備！") %>',
                    fileUploadValue: '<%= PageLangs.Get("eform022_validate_fileUploadValue", "匯入內容的格式錯誤，請參考“資產匯入範例下載”的內容格式！") %>',
                    fileNullValue: '<%= PageLangs.Get("eform022_validate_fileNullValue", "請選擇檔案！") %>',
                    fileExtValue: '<%= PageLangs.Get("eform022_validate_fileExtValue", "匯入檔案類型不符，僅支援副檔名為 *.xls, *.xlsx！") %>',

                };
                if (agent['FormTablesByName']['APP_EFORM_COMMON'].Rows.length > 0) {
                    initGetTTtype(agent['FormTablesByName']['APP_EFORM_COMMON'].Rows);
                }
                initAtcAsNoSource();
                if (agent['FormTablesByName']['FRM022_D1'].Rows.length > 0) {
                    initD1AutoComplete(agent['FormTablesByName']['FRM022_D1'].Rows);
                    initD1KeepUser(agent['FormTablesByName']['FRM022_D1'].Rows);
                }
                $('#txtLeeamt input').on('blur', function () {
                    checkLeeamt(this);
                })
                $($("div[id=txtAsNo] ")).find('input').prop('disabled', true);
                $($("div[id=txtAsNo] ")).addClass('bg-light');

                $('input[name^=UcAtcAsNoInfo').on('blur', function (e) {
                    var $this = $('#' + e.target.id).parent()
                    if ($($this).find('input[id *= _txt_Text]').val().length == 0) {//資產編號為必填！
                        var $target = $('#' + e.target.id).closest('#trD1')
                        $($target).find('#ddlAsType select').val('');
                        $($target).find('#txtAsNo input').val('');
                        $($target).find('#txtAsDesc input').val('');
                        $($target).find('#txtLeeamt input').val('');
                        $($target).find('#dtpGetDate input').val('');
                        $($target).find('#txtKeepUser input').val('');
                        $($target).find('#txtKeepUserName input').val('');
                        $($target).find('#txtKeepUserInfo input').val('');
                        $($target).find('#txtStorage input').val('');
                    }
                })

            });
        </script>
    </form>
</body>
</html>
