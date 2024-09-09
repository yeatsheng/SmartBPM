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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UCApproveType.ascx" TagName="ucApproveType" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM021";
        var d1Table = "FRM021_D1";
        var srv = new FRM021Service(_dbSrv);
        var _procSrv = new ProcessService();
        var formData = GetFormData<Form021Data>();
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        uceFormHeader.FormName = PageLangs.Get("eform021_FormName", "證明文件");
        lblReturnDateTitle.Text = PageLangs.Get("eform021_lblReturnDateTitle", "預計歸還日期");
        lblLendDateTitle.Text = PageLangs.Get("EForm021_LendDate", "借出日期");
        lblRealReturnDateTitle.Text = PageLangs.Get("EForm021_RealReturnDate", "歸還日期");
        chkNeedSeal.Text = PageLangs.Get("EForm021_IsNeedSeal", "需要用印");

        uctApproveType.CoCode = formData.APP_EFORM_COMMON.Cocode;
        uctApproveType.DeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO;
        if (!uctApproveType.IsActive)
        {
            thContent.Visible = false;
        }
        uctApproveType.BindTable = masterTable;

        tableD1.SetGridAttr(d1Table);
        rblDocClass.XDataBind = rblDocClass.GetBPMBindingString(d1Table);
        lblDocName.XDataBind = lblDocName.GetBPMBindingString(d1Table);
        hidDocNo.XDataBind = hidDocNo.GetBPMBindingString(d1Table);
        hidDocType.XDataBind = hidDocType.GetBPMBindingString(d1Table);
        hidIsPersonal.XDataBind = hidIsPersonal.GetBPMBindingString(d1Table);
        lblFormatName.XDataBind = lblFormatName.GetBPMBindingString(d1Table);
        lblQty.XDataBind = lblQty.GetBPMBindingString(d1Table);
        hidNeedDate.XDataBind = hidNeedDate.GetBPMBindingString(d1Table);
        hidReturnDate.XDataBind = hidReturnDate.GetBPMBindingString(d1Table);
        uctRemark.XDataBind = uctRemark.GetBPMBindingString(d1Table);
        dtpLendDate.XDataBind = dtpLendDate.GetBPMBindingString(d1Table);
        dtpRealReturnDate.XDataBind = dtpRealReturnDate.GetBPMBindingString(d1Table);

        if (formData.FRM021.IsShowDocClass.Equals("Y"))
        {
            divDocClass.Visible = true;
            var docclassoptons = formData.FRM021.DocClassOptions.Split(';');
            foreach (var text in docclassoptons)
            {
                var textitem = text.Split('_');
                rblDocClass.Items.Add(new ListItem(textitem[1], textitem[0]));
            }
            lblReturnDateTitle.Visible = true;
            lblReturnDate.Visible = true;
            lblReturnDateTitle.HiddenExpress = string.Format("javascript('showReturnDate',{0},{1})", rblDocClass.XDataBind, hidDocNo.XDataBind);
            lblReturnDate.HiddenExpress = string.Format("javascript('showReturnDate',{0},{1})", rblDocClass.XDataBind, hidDocNo.XDataBind);
        }

        lblNeedDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidNeedDate.XDataBind);
        lblReturnDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidReturnDate.XDataBind);

        hidGroupChairman.Value = groupChairman;
        //在集團董事長的前一個簽核者關卡顯示上呈按鈕
        if (FormSetting.IsShowReportTo && GetBPstation().Equals("A") && LoginUser.UserID.Equals(srv.ReportToPreSigner(formData)))
        {
            uceFormApply.HasReportTo = true;
            hidIsReportToChairman.Value = "NO"; //送件的狀態判斷，送件略過集董
        }

        hidLendDate.XDataBind = hidLendDate.GetBPMBindingString(d1Table);
        lblLendDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidLendDate.XDataBind);
        hidRealReturnDate.XDataBind = hidRealReturnDate.GetBPMBindingString(d1Table);
        lblRealReturnDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidRealReturnDate.XDataBind);
        hidNeedSeal.XDataBind = hidNeedSeal.GetBPMBindingString(masterTable);
        chkNeedSeal.HiddenExpress = string.Format("javascript('NeedSealLoad',{0})", hidNeedSeal.XDataBind);


        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
            hidDestinationUserA.Value = formData.FRM021.DestinationUserA;
            hidApproveType.Value = formData.FRM021.ApproveType;
        }

        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }

        foreach (ListItem listItem in rblDocClass.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform021_DocClass_{0}", listItem.Value), listItem.Text);
        }

        if (string.IsNullOrEmpty(formData.FRM021.IsShowSeal) || !formData.FRM021.IsShowSeal.Equals("Y"))
        {
            thShowSeal.Visible = false;
        }

        if (!thContent.Visible && !thShowSeal.Visible)
        {
            thGno.Visible = false;
        }
        hidGroupForm.XDataBind = hidGroupForm.GetBPMBindingString(masterTable);
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform021.js?20230725001"></script>
    <style>
        .RowStyle {
            margin-top: 100px;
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
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="C"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <aspxform:XTextBox ID="hidGroupForm" runat="server" HiddenInput="true"></aspxform:XTextBox>
                    </div>
                    <table class="table table-bordered" id="tableD1" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="TBborder d-none" style="width: 100px;" id="thGno" runat="server"></th>
                                <th class="pt-0 pl-0 pb-0 pr-0">
                                    <div class="row TBborder" id="thContent" runat="server">
                                        <div class="col-2 Title bg-gray">
                                            <%=PageLangs.Get("EForm021_ApproveType", "簽核類別")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <uc3:ucApproveType ID="uctApproveType" runat="server" ReadOnly="true" />
                                        </div>
                                    </div>
                                    <div class="row TBborder" id="thShowSeal" runat="server">
                                        <div class="col-2 Title bg-gray">
                                            <%=PageLangs.Get("EForm021_NeedSeal", "用印需求")%>
                                        </div>
                                        <div class="col-10 ContentB tr-box AlignL pl-3">
                                            <aspxform:XCheckBox ID="chkNeedSeal" runat="server" Enabled="false" />
                                            <aspxform:XTextBox ID="hidNeedSeal" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="TBborder bg-yellow d-none" style="width: 100px;">
                                    <div class="Title RowStyle">
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></div>
                                </td>
                                <td class="pt-0 pl-0 pb-0 pr-0">
                                    <div id="divDocClass" class="row TBborder" runat="server" visible="false">
                                        <div class="col-2 Title bg-gray">
                                            <%=PageLangs.Get("EForm021_IsShowDocClass", "文件類型")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XRadioButtonList ID="rblDocClass" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                            </aspxform:XRadioButtonList>
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <%=PageLangs.Get("EForm021_Doc", "申請種類")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XLabel ID="lblDocName" runat="server"></aspxform:XLabel>
                                            <aspxform:XTextBox ID="hidDocNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            <aspxform:XTextBox ID="hidDocType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            <aspxform:XTextBox ID="hidIsPersonal" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <%=PageLangs.Get("EForm021_FormatType", "格式")%>
                                        </div>
                                        <div class="col-4 ContentB">
                                            <aspxform:XLabel ID="lblFormatName" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-2 Title bg-gray">
                                            <%=PageLangs.Get("EForm021_Qty", "份數")%>
                                        </div>
                                        <div class="col-4 ContentB">
                                            <aspxform:XLabel ID="lblQty" runat="server"></aspxform:XLabel>
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <%=PageLangs.Get("EForm021_NeedDate", "需用日期")%>
                                        </div>
                                        <div class="col-4 ContentB">
                                            <aspxform:XLabel ID="lblNeedDate" runat="server"></aspxform:XLabel>
                                            <aspxform:XTextBox ID="hidNeedDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                        <div class="col-2 Title">
                                            <aspxform:XLabel ID="lblReturnDateTitle" runat="server" Visible="false"></aspxform:XLabel>
                                        </div>
                                        <div class="col-4 ContentB">
                                            <aspxform:XLabel ID="lblReturnDate" runat="server" Visible="false"></aspxform:XLabel>
                                            <aspxform:XTextBox ID="hidReturnDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <%=PageLangs.Get("EForm021_Remark", "用途說明")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <uc3:ucHtmlText ID="uctRemark" runat="server" />
                                        </div>
                                    </div>
                                    <div id="divBStation" class="row TBborder d-none" runat="server">
                                        <div class="col-2 Title bg-gray">
                                            <aspxform:XLabel ID="lblLendDateStar" CssClass="font-red d-none" runat="server" Text="*"></aspxform:XLabel>
                                            <aspxform:XLabel ID="lblLendDateTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-4 ContentB">
                                            <aspxform:XDateTimePicker ID="dtpLendDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="d-none" />
                                            <aspxform:XLabel ID="lblLendDate" runat="server" CssClass="d-none"></aspxform:XLabel>
                                            <aspxform:XTextBox ID="hidLendDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                        <div class="col-2 Title bg-gray">
                                            <aspxform:XLabel ID="lblRealReturnDateStar" CssClass="font-red d-none" runat="server" Text="*"></aspxform:XLabel>
                                            <aspxform:XLabel ID="lblRealReturnDateTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-4 ContentB">
                                            <aspxform:XDateTimePicker ID="dtpRealReturnDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="d-none" />
                                            <aspxform:XLabel ID="lblRealReturnDate" runat="server" CssClass="d-none"></aspxform:XLabel>
                                            <aspxform:XTextBox ID="hidRealReturnDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </td>
                            </tr>
                        </tbody>
                        <tfoot>
                        </tfoot>
                    </table>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidApproveType" runat="server">
                <input type="hidden" id="hidDestinationUserA" runat="server">
                <input type="hidden" id="hidIsReportToChairman" runat="server">
                <input type="hidden" id="hidGroupChairman" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                return applyDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data, action) {
                return applyDoTransaction(data, action);
            }

            TOPCO.FnsReady.push(function () {
                var frm021 = agent.FormTablesByName.FRM021.Rows[0];
                var rows = agent.FormTablesByName['FRM021_D1'].Rows;
                var count = rows.length;
                for (var i = 0; i < count; i++) {
                    if ($('#hidBpStation').val() == 'B' && rows[i]['DocClass'] == '0' && rows[i]['DocNo'] != '28') {
                        $("div[id=divBStation]").eq(i).removeClass('d-none');
                        $("div[id=lblLendDateStar]").eq(i).removeClass('d-none');
                        $("div[id=lblRealReturnDateStar]").eq(i).removeClass('d-none');
                        $("div[id=dtpLendDate]").eq(i).removeClass('d-none');
                        $("div[id=dtpRealReturnDate]").eq(i).removeClass('d-none');
                    }
                    if (rows[i]['LendDate'] != '' && rows[i]['RealReturnDate'] != '') {
                        $("div[id=divBStation]").eq(i).removeClass('d-none');
                        $("div[id=lblLendDate]").eq(i).removeClass('d-none');
                        $("div[id=lblRealReturnDate]").eq(i).removeClass('d-none');
                    }
                }
                //多筆時顯示編號
                if (count > 1) {
                    for (var i = 0; i < count; i++) {
                        $("div[id=gnoD1]").eq(i).parent().parent().removeClass('d-none');
                    }
                    if ($('#hidApproveType').val() != '' || frm021["IsShowSeal"] == "Y") {
                        $('#thGno').removeClass('d-none');
                    }
                }
            });

            validateMsg = {
                dtpLendDateValue: '<%= PageLangs.Get("eform021_validate_dtpLendDate","借出日期為必填！") %>',
                dtpLendDateErrorValue: '<%= PageLangs.Get("eform021_validate_dtpLendDateError","借出日期需大於等於系統日！") %>',
                dtpRealReturnDateValue: '<%= PageLangs.Get("eform021_validate_dtpRealReturnDate","歸還日期為必填！") %>',
                dtpRealReturnDateErrorValue: '<%= PageLangs.Get("eform021_validate_dtpRealReturnDateError","歸還日期需大於等於系統日！") %>',
            };
        </script>
    </form>
</body>
</html>
