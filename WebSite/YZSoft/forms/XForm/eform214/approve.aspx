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


        var masterTable = "FRM214";
        var d1Table = "FRM214_D1";
        uceFormHeader.FormName = PageLangs.Get("eform214_FormName", "育兒津貼申請單");
        hidFormName.Value = PageLangs.Get("eform214_FormName", "育兒津貼申請單");

        //明細表
        tableD1.SetGridAttr(d1Table, trHeaderCounts: 2, trCounts: 1);
        //tableD1.SetGridAttr(d1Table );
        lblChildNameTitle.Text = PageLangs.Get("eform214_lblChildNameTitle", "兒童姓名");
        lblChildName.XDataBind = lblChildName.GetBPMBindingString(d1Table);

        lblChildIDTitle.Text = PageLangs.Get("eform214_lblChildIDTitle", "兒童身份證字號");
        lblChildID.XDataBind = lblChildID.GetBPMBindingString(d1Table);

        lblChildBirthdayTitle.Text = PageLangs.Get("eform214_lblChildBirthdayTitle", "兒童出生年月日");
        hidChildBirthday.XDataBind = hidChildBirthday.GetBPMBindingString(d1Table);
        lblChildBirthday.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidChildBirthday.XDataBind);

        lblAllowanceDateTitle.Text = PageLangs.Get("eform214_lblAllowanceDateTitle", "津貼起算日");
        //dtpAllowanceDate.XDataBind = dtpAllowanceDate.GetBPMBindingString(d1Table);
        hidAllowanceDate.XDataBind = hidAllowanceDate.GetBPMBindingString(d1Table);
        lblAllowanceDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidAllowanceDate.XDataBind);

        lblAllowanceTitle.Text = PageLangs.Get("eform214_lblAllowanceTitle", "建議補助金額");
        //txtAllowance.XDataBind = txtAllowance.GetBPMBindingString(d1Table);
        lblAllowance.XDataBind = lblAllowance.GetBPMBindingString(d1Table);
        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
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
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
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

                    <div class="mt-4 mb-4">
                        <%--明細表--%>
                        <table class="table table-bordered " id="tableD1" runat="server" style="width: 100%; margin-top: -1px;">
                            <thead>
                                <tr class="bg-gray">
                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                    <td class="col-2" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XLabel ID="lblChildNameTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class="col-2" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XLabel ID="lblChildIDTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class="col-2" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XLabel ID="lblChildBirthdayTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class="col-2" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XLabel ID="lblAllowanceDateTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class="col-2" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XLabel ID="lblAllowanceTitle" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class="col-1" style="margin-top: -1px; border: 1px solid #b6b6b6 !important"></td>
                                </tr>
                                <tr>
                                    <td class="d-none" style="width: 100px;" runat="server"></td>
                                    <%--兒童姓名--%>
                                    <td class="col-2" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XTextBox ID="txtChildName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <%--身分證字號--%>
                                    <td class="col-2" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XTextBox ID="txtChildID" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <%--出生年月日--%>
                                    <td class="col-2" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XDateTimePicker ID="dtpChildBirthday" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-auto" />
                                    </td>
                                    <%--津貼起算日--%>
                                    <td class="col-2" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XDateTimePicker ID="dtpAllowanceDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-auto" />
                                    </td>
                                    <%--建議補助金額--%>
                                    <td class="col-2" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <aspxform:XTextBox ID="txtAllowance" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                    </td>
                                    <td class=" col-1 align-middle" id="divAdd" name="divAdd" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <button id="btnAdd" name="btnAdd" type="button" class="btn btn-secondary m-0" onclick="addD1Row()"><%=PageLangs.Get("eform214_D1AddItem", "新增")%></button>
                                    </td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr id="trD1" name="trD1">
                                    <td class="TBborder bg-yellow col-auto align-middle Border-right-0 d-none" name="divGno" style="width: 50px; margin-top: -1px" id="divGno">
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                    </td>
                                    <%--兒童姓名--%>
                                    <td class="col-2" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <%--<aspxform:XTextBox ID="txtChildName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                        <aspxform:XLabel ID="lblChildName" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <%--身分證字號--%>
                                    <td class="col-2" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <%--<aspxform:XTextBox ID="txtChildID" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                        <aspxform:XLabel ID="lblChildID" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <%--出生年月日--%>
                                    <td class="col-2" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <%--<aspxform:XDateTimePicker ID="dtpChildBirthday" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-auto" />--%>
                                        <aspxform:XTextBox ID="hidChildBirthday" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XLabel ID="lblChildBirthday" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <%--津貼起算日--%>
                                    <td class="col-2" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <%--<aspxform:XDateTimePicker ID="dtpAllowanceDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-auto" />--%>
                                        <aspxform:XTextBox ID="hidAllowanceDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XLabel ID="lblAllowanceDate" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <%--建議補助金額--%>
                                    <td class="col-2" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <%--<aspxform:XTextBox ID="txtAllowance" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>--%>
                                        <aspxform:XLabel ID="lblAllowance" runat="server" CssClass="text-break"></aspxform:XLabel>
                                    </td>
                                    <td class=" col-1 align-middle" id="divDel" name="divDel" style="margin-top: -1px; border: 1px solid #b6b6b6 !important">
                                        <button id="btnDel" name="btnDel" type="button" class="btn btn-danger" onclick="delD1Row(this);"><%=PageLangs.Get("eform214_D1DelItem", "刪除")%></button>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                                <tr>
                                    <td class="tg-0pky" colspan="7" style="border: 1px solid #b6b6b6 !important"></td>
                                </tr>
                            </tfoot>
                        </table>


                    </div>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>

                    <h2 class="SubTitle"><%= PageLangs.Get("eform214_label_SubTitle","注意事項：") %></h2>
                    <p class="ListText font-red"><%= PageLangs.Get("eform214_label_ListText1","1. 同仁符合資格生效日，當月津貼依天數比例計算。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform214_label_ListText2","2. 同仁離職時，當月津貼依天數比例計算。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform214_label_ListText3","3. 兒童出生日及滿六歲時，當月津貼依天數比例計算。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform214_label_ListText4","4. 逾當月15日申請完成，津貼延至次月發放。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform214_label_ListText5","5. 附加檔案請檢附戶口名簿。") %></p>
                    <p class="ListText font-red"><%= PageLangs.Get("eform214_label_ListText6","6. 新生兒之育兒津貼申請，應於出生日起60日內辦理。") %></p>

                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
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
                    uceFormFileUploadValue: '<%= PageLangs.Get("eform214_validate_uceFormFileUploadValue", "附件提供戶口名簿影本！") %>',
                    txtChildNameValue: '<%= PageLangs.Get("eform214_validate_txtChildNameValue", "兒童姓名為必填！") %>',
                    txtChildIDValue: '<%= PageLangs.Get("eform214_validate_txtChildIDValue", "身分證字號為必填！") %>',
                    dtpChildBirthdayValue: '<%= PageLangs.Get("eform214_validate_dtpChildBirthdayValue", "出生年月日為必填！") %>',
                    dtpAllowanceDateValue: '<%= PageLangs.Get("eform214_validate_dtpAllowanceDateValue", "津貼起算日為必填！") %>',
                    txtAllowanceError1Value: '<%= PageLangs.Get("eform214_validate_txtAllowanceError1Value", "津貼起算日為必填！") %>',

                    txtChildIDErrorValue: '<%= PageLangs.Get("eform214_validate_txtChildIDErrorValue", "無效的身份證字號！") %>',

                    ChildAgeErrorValue: '<%= PageLangs.Get("eform214_validate_ChildAgeErrorValue", "兒童歲數未符合未滿6歲資格！") %>',
                    D1NullValue: '<%= PageLangs.Get("eform214_validate_D1NullValue", "請新增需申請的兒童資料！") %>',
                    D1ApprovedValue: '<%= PageLangs.Get("eform214_validate_D1ApprovedValue", "已申請！") %>',

                    dtpAllowanceDateError1Value: '<%= PageLangs.Get("eform214_validate_dtpAllowanceDateError1Value", "津貼起算日不得小於2022/05/01！") %>',
                    dtpAllowanceDateError2Value: '<%= PageLangs.Get("eform214_validate_dtpAllowanceDateError2Value", "新生兒已逾60天申請，津貼起算日應於當月1日後起算！") %>',
                    txtAllowanceError2Value: '<%= PageLangs.Get("eform214_validate_txtAllowanceError2Value", "建議補助金額只允許輸入數字！") %>',

                };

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
