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
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM022";
        var d1Table = "FRM022_D1";
        var srv = new FRM022Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform022_FormName", "資產異動簽呈");
        //hidFormName.Value = PageLangs.Get("eform022_FormName", "資產異動簽呈");

        lblApplyTypeTitle.Text = PageLangs.Get("eform022_lblApplyTypeTitle", "申請類別");
        var dtApplyType = srv.GetApplyType(LoginUser.CoCode);
        ddlApplyType.Items.Add(new ListItem("", ""));
        foreach (var item in dtApplyType)
        {
            ListItem listItem = new ListItem(item.ApplyTypeName.ToString(), item.ApplyType.ToString());
            ddlApplyType.Items.Add(listItem);
        }

        ddlApplyType.XDataBind = ddlApplyType.GetBPMBindingString(masterTable);
        lblTopicTitle.Text = PageLangs.Get("eform022_lblTopicTitle", "主旨");
        txtTopic.XDataBind = txtTopic.GetBPMBindingString(masterTable);
        lblContentTitle.Text = PageLangs.Get("eform022_lblContentTitle", "說明");
        txtContent.XDataBind = txtContent.GetBPMBindingString(masterTable);


        //明細表
        //綁定明細表
        tableD1.SetGridAttr(d1Table);
        UcAtcAsNo.CoCode = LoginUser.CoCode;
        UcAtcAsNo.DataBind();
        atcAsNo.XDataBind = atcAsNo.GetBPMBindingString(d1Table);
        atcAsNo.HiddenExpress = string.Format("javascript('AsNoValueChange',{0})", atcAsNo.XDataBind);

        lblAsNoTitle.Text = PageLangs.Get("eform022_lblAsNoTitle", "資產編號");

        lblAsTypeTitle.Text = PageLangs.Get("eform022_lblAsTypeTitle", "資產類別");
        ddlAsType.XDataBind = ddlAsType.GetBPMBindingString(d1Table);
        ddlAsType.Items.Add(new ListItem("", ""));
        ddlAsType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform022_ddlAsType_{0}", "A"), "A類 – 固定資產"), "A"));
        ddlAsType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform022_ddlAsType_{0}", "B"), "B類 – 一般資產"), "B"));
        ddlAsType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform022_ddlAsType_{0}", "C"), "C類 – 租賃資產"), "C"));




        lblAsDescTitle.Text = PageLangs.Get("eform022_lblAsDescTitle", "資產名稱");
        txtAsDesc.XDataBind = txtAsDesc.GetBPMBindingString(d1Table);

        lblLeeAmtTitle.Text = PageLangs.Get("eform022_lblLeeAmtTitle", "殘值");
        txtLeeAmt.XDataBind = txtLeeAmt.GetBPMBindingString(d1Table);

        lblGetDateTitle.Text = PageLangs.Get("eform022_lblGetDateTitle", "取得日期");
        dtpGetDate.XDataBind = dtpGetDate.GetBPMBindingString(d1Table);


        lblKeepUserTitle.Text = PageLangs.Get("eform022_lblKeepUserTitle", "原管理人");
        txtKeepUser.XDataBind = txtKeepUser.GetBPMBindingString(d1Table);

        lblStorageTitle.Text = PageLangs.Get("eform022_lblStorageTitle", "原存放地點");
        txtStorage.XDataBind = txtStorage.GetBPMBindingString(d1Table);

        lblContentTitleD1.Text = PageLangs.Get("eform022_lblContentTitleD1", "其他說明");
        tx1Content.XDataBind = tx1Content.GetBPMBindingString(d1Table);



        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
        }
        if (Array.IndexOf(new string[] { "F" }, GetBPstation()) != -1)
        {

        }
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
    <script src="../../scripts/eForm/eform022.js?20231006010"></script>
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
                        <%--申請類別--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <aspxform:XLabel ID="lblApplyTypeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XDropDownList ID="ddlApplyType" runat="server" CssClass="w-25">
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
                        <%--標題--%>
                        <%--  <div>
                            <span id="lblD1Title2" class="pt-1 pb-1 text-left">
                                <%=PageLangs.Get("eform022_lblD1Title1", "資產細說明")%>(
                                <font id="lblD1Title1" class="text-primary"><%=PageLangs.Get("eform022_lblD1Title1", "細目資料請洽行政")%></font>)
                            </span>
                        </div>--%>
                        <%--明細表--%>
                        <table class="table table-bordered " id="tableD1" runat="server" style="width: 100%; margin-top: -1px">
                            <thead>
                                <tr class=" col-2 bg-gray ">
                                    <td class="d-none" style="width: 100px;" id="thGnoA" runat="server"></td>
                                    <td colspan="6" class="text-left">
                                        <span id="lblD1Title2" class="pt-1 pb-1">
                                            <%=PageLangs.Get("eform022_lblD1Title1", "資產細說明")%>(
                                            <font id="lblD1Title1" class="text-primary"><%=PageLangs.Get("eform022_lblD1Title1", "細目資料請洽行政")%></font>)
                                        </span>
                                    </td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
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
                                            <div class="col-10 ContentB">
                                                <div id="divAtcAsNo" class="w-100 d-flex align-items-center">
                                                    <uc3:UcAtcAsNo runat="server" ID="UcAtcAsNo" />
                                                </div>
                                                <aspxform:XTextBox ID="atcAsNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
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
                                                <aspxform:XLabel ID="lblLeeAmtTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XTextBox ID="txtLeeAmt" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" MaxLength="9"></aspxform:XTextBox>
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
                                                <aspxform:XTextBox ID="txtKeepUser" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="txtKeepUserName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                            <%--原存放地點--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblStorageTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XTextBox ID="txtStorage" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--其他說明--%>
                                        <div class="row TBborder" runat="server">
                                            <div class="col-2 Title bg-gray ">
                                                <%--<span class="font-red">*</span>--%>
                                                <aspxform:XLabel ID="lblContentTitleD1" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-10 ContentB d-flex align-items-center">
                                                <aspxform:XTextBox ID="tx1Content" runat="server" Rows="2" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                            </div>
                                        </div>

                                    </td>
                                    <td class=" col-1 align-middle d-none" id="divDel" name="divDel" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <button id="btnDel" type="button" class="btn btn-danger" onclick="delD1Row(this);"><%=PageLangs.Get("eform119_D3DelItem", "刪除")%></button>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                                <tr>
                                    <td class="tg-0pky" colspan="3" style="border: 1px solid #b6b6b6 !important">
                                        <button type="button" class="btn btn-secondary" onclick="addD1Row()"><%=PageLangs.Get("eform119_D3AddItem", "加入項目")%></button>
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
                    <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>

                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidFormName" runat="server">
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <style>
            /*避免部分格線異常(雙欄、下拉選單)*/
            .TBborder {
                margin-top: -0.8px !important;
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

                    txtLeeAmtIsNaNValue: '<%= PageLangs.Get("eform022_validate_txtLeeAmtIsNaN", "數量需為整數！") %>',
                    txtLeeAmtValue: '<%= PageLangs.Get("eform022_validate_txtLeeAmt", "整數只支援9位數！") %>',
                };
            });

            //if (agent['FormTablesByName']['FRM022_D1'].Rows.length > 0) {
            //    initD1AutoComplete(agent['FormTablesByName']['FRM022_D1'].Rows);
            //} else {
            //    agent.findGridFromTableName('', 'FRM022_D1').clearBlocks();
            //}


        </script>
    </form>
</body>
</html>
