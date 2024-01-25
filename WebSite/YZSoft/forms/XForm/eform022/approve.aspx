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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM022";
        var d1Table = "FRM022_D1";
        var srv = new FRM022Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform022_FormName", "資產異動簽呈");
        hidFormName.Value = PageLangs.Get("eform022_FormName", "資產異動簽呈");

        lblApplyTypeTitle.Text = PageLangs.Get("eform022_lblApplyTypeTitle", "申請類別");
        hidApplyType.XDataBind = hidApplyType.GetBPMBindingString(masterTable);
        lblApplyTypeName.XDataBind = lblApplyTypeName.GetBPMBindingString(masterTable);

        lblTopicTitle.Text = PageLangs.Get("eform022_lblTopicTitle", "主旨");
        lblTopic.XDataBind = lblTopic.GetBPMBindingString(masterTable);
        lblContentTitle.Text = PageLangs.Get("eform022_lblContentTitle", "說明");
        uhtContent.XDataBind = uhtContent.GetBPMBindingString(masterTable);

        lblApplyEmpPraCoCode.XDataBind = lblApplyEmpPraCoCode.GetBPMBindingString(masterTable);
        lblApplyEmpPraCoCode.Text = LoginUser.Practice_Cocode;

        hidHasClassA.XDataBind = hidHasClassA.GetBPMBindingString(masterTable);
        hidHasClassB.XDataBind = hidHasClassB.GetBPMBindingString(masterTable);
        hidHasClassC.XDataBind = hidHasClassC.GetBPMBindingString(masterTable);
        
        //明細表
        //綁定明細表
        tableD1.SetGridAttr(d1Table);

        lblAsNoTitle.Text = PageLangs.Get("eform022_lblAsNoTitle", "資產編號");
        lblAsNo.XDataBind = lblAsNo.GetBPMBindingString(d1Table);

        lblAsTypeTitle.Text = PageLangs.Get("eform022_lblAsTypeTitle", "資產類別");
        lblAsTypeName.XDataBind = lblAsTypeName.GetBPMBindingString(d1Table);

        lblAsDescTitle.Text = PageLangs.Get("eform022_lblAsDescTitle", "資產名稱");
        lblAsDesc.XDataBind = lblAsDesc.GetBPMBindingString(d1Table);

        lblLeeamtTitle.Text = PageLangs.Get("eform022_lblLeeamtTitle", "殘值");
        hidLeeamt.XDataBind = hidLeeamt.GetBPMBindingString(d1Table);
        lblLeeamt.HiddenExpress = string.Format("javascript('GetThousands',{0})", hidLeeamt.XDataBind);

        lblGetDateTitle.Text = PageLangs.Get("eform022_lblGetDateTitle", "取得日期");
        hidGetDate.XDataBind = hidGetDate.GetBPMBindingString(d1Table);
        lblGetDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidGetDate.XDataBind);


        lblKeepUserTitle.Text = PageLangs.Get("eform022_lblKeepUserTitle", "原管理人");
        //lblKeepUser.XDataBind = lblKeepUser.GetBPMBindingString(d1Table);
        //lblKeepUserName.XDataBind = lblKeepUserName.GetBPMBindingString(d1Table);

        lblStorageTitle.Text = PageLangs.Get("eform022_lblStorageTitle", "原存放地點");
        lblStorage.XDataBind = lblStorage.GetBPMBindingString(d1Table);

        lblNewKeepUserTitle.Text = PageLangs.Get("eform022_lblNewKeepUserTitle", "新原管理人");
        hidNewKeepUser.XDataBind = hidNewKeepUser.GetBPMBindingString(d1Table);
        hidNewKeepUserName.XDataBind = hidNewKeepUserName.GetBPMBindingString(d1Table);
        lblNewKeepUserInfo.HiddenExpress = string.Format("javascript('GetNewKeepUserInfo',{0})", hidNewKeepUser.XDataBind);

        lblNewStorageTitle.Text = PageLangs.Get("eform022_lblNewStorageTitle", "新原存放地點");
        lblNewStorage.XDataBind = lblNewStorage.GetBPMBindingString(d1Table);


        lblContentTitleD1.Text = PageLangs.Get("eform022_lblContentTitleD1", "其他說明");
        lblContent.XDataBind = lblContent.GetBPMBindingString(d1Table);



        if (Request["tid"] != null)
        {
            hidDataTid.Value = Request["tid"].ToString();
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
        if (Array.IndexOf(new string[] { "B" }, GetBPstation()) != -1)
        {
            uceFormApply.HasUnderstand = true;//顯示同意和瞭解按鈕
        }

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
    <script src="../../scripts/eForm/eform022.js?20231204016"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->

                    <div class="mt-4">
                        <aspxform:XLabel ID="lblApplyEmpPraCoCode" runat="server" Visible="false"></aspxform:XLabel>
                        <aspxform:XTextBox ID="hidHasClassA" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidHasClassB" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidHasClassC" runat="server" HiddenInput="true"></aspxform:XTextBox>

                        <%--申請類別--%>
                        <div class="row TBborder " runat="server">
                            <div class="col-2 Title bg-gray">
                                <aspxform:XLabel ID="lblApplyTypeTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XTextBox ID="hidApplyType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XLabel ID="lblApplyTypeName" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--主旨--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblTopicTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblTopic" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                        <%--說明--%>
                        <div class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray ">
                                <aspxform:XLabel ID="lblContentTitle" runat="server"></aspxform:XLabel>
                            </div>
                            <div class="col-10 ContentB d-flex align-items-center">
                                <uc3:ucHtmlText ID="uhtContent" runat="server" />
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
                                        <span id="lblD1Title2" class="pt-1 pb-1">
                                            <%=PageLangs.Get("eform022_lblD1Title2", "資產細目說明")%> 
                                        </span>
                                    </td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr id="trD1" name="trD1">
                                    <td class="TBborder bg-yellow col-auto align-middle Border-right-0 d-none" name="divGno" style="width: 50px; margin-top: -1px" id="divGno">
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                    </td>
                                    <td class="col-12 p-0">
                                        <%--資產編號--%>
                                        <div class="row TBborder" runat="server">
                                            <div class="col-2 Title bg-gray">
                                                <aspxform:XLabel ID="lblAsNoTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-10 ContentB">
                                                <aspxform:XLabel ID="lblAsNo" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--資產類別、資產名稱--%>
                                        <div class="row TBborder" runat="server" id="divAccountName">
                                            <%--資產類別--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblAsTypeTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblAsTypeName" runat="server"></aspxform:XLabel>
                                            </div>
                                            <%--資產名稱--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblAsDescTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblAsDesc" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--殘值、取得日期--%>
                                        <div class="row TBborder" runat="server" id="div1">
                                            <%--殘值--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblLeeamtTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblLeeamt" runat="server"></aspxform:XLabel>
                                                <aspxform:XTextBox ID="hidLeeamt" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                            <%--取得日期--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblGetDateTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblGetDate" runat="server"></aspxform:XLabel>
                                                <aspxform:XTextBox ID="hidGetDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <%--原管理人、原存放地點--%>
                                        <div class="row TBborder" runat="server" id="div2">
                                            <%--原管理人--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblKeepUserTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblKeepUserInfo" runat="server"></aspxform:XLabel>
                                            </div>
                                            <%--原存放地點--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblStorageTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblStorage" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--新原管理人、新原存放地點--%>
                                        <div class="row TBborder d-none" runat="server" name="divNewKeepUser">
                                            <%--新原管理人--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblNewKeepUserTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblNewKeepUserInfo" runat="server"></aspxform:XLabel>
                                                <aspxform:XTextBox ID="hidNewKeepUser" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidNewKeepUserName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                            <%--新原存放地點--%>
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblNewStorageTitle" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblNewStorage" runat="server"></aspxform:XLabel>
                                            </div>
                                        </div>
                                        <%--其他說明--%>
                                        <div class="row TBborder" runat="server">
                                            <div class="col-2 Title bg-gray ">
                                                <aspxform:XLabel ID="lblContentTitleD1" runat="server"></aspxform:XLabel>
                                            </div>
                                            <div class="col-10 ContentB d-flex align-items-center">
                                                <uc3:ucHtmlText ID="lblContent" runat="server" />
                                            </div>
                                        </div>

                                    </td>

                                </tr>
                            </tbody>
                            <tfoot>
                            </tfoot>
                        </table>


                    </div>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <div class="mb-4"></div>
                    <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidFormName" runat="server">
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidDataTid" runat="server" />
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <style>
            /*避免部分格線異常(雙欄、下拉選單)*/
            .TBborder {
                margin-top: -1px !important;
            }
        </style>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return applyDoTransaction(data);
            };

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return applyDoTransaction(data);
            };

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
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
                    
                };
                if (agent['FormTablesByName']['FRM022_D1'].Rows.length > 0) {
                    initD1KeepUser(agent['FormTablesByName']['FRM022_D1'].Rows);
                }
                UIChange();
            });
            TOPCO.FnAfterPost = function (data) {
                //送件提交後事件              
            };
            TOPCO.FnAfterRecedeApply = function (data) {
                //退件給申請人事件  
            };
            TOPCO.FnAfterRecedeOther = function (data) {
                //退件給非申請人事件
            };
        </script>
    </form>
</body>
</html>
