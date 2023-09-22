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
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM021";
        var d1Table = "FRM021_D1";
        var srv = new FRM021Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform021_FormName", "證明文件");
        lblNeedDateTitle.Text = PageLangs.Get("EForm021_NeedDate", "需用日期");
        lblReturnDateTitle.Text = PageLangs.Get("eform021_lblReturnDateTitle", "預計歸還日期");

        uctApproveType.CoCode = LoginUser.CoCode;
        uctApproveType.DeptNo = LoginUser.UserDeptNo;
        uctApproveType.EmpNo = LoginUser.UserID;
        if (!uctApproveType.HasApproveType())
        {
            thContent.Visible = false;
            hidIsShowApproveType.Value = "false";
        }
        uctApproveType.BindTable = masterTable;
        chkIsNeed.XDataBind = chkIsNeed.GetBPMBindingString(masterTable);
        hidNeedSeal.XDataBind = hidNeedSeal.GetBPMBindingString(masterTable);
        chkIsNeed.Text = PageLangs.Get("EForm021_IsNeedSeal", "需要用印");

        tableD1.SetGridAttr(d1Table);
        rblDocClass.XDataBind = rblDocClass.GetBPMBindingString(d1Table);
        ddlDocNo.XDataBind = ddlDocNo.GetBPMBindingString(d1Table);
        hidDocName.XDataBind = hidDocName.GetBPMBindingString(d1Table);
        hidDocType.XDataBind = hidDocType.GetBPMBindingString(d1Table);
        hidIsPersonal.XDataBind = hidIsPersonal.GetBPMBindingString(d1Table);
        ddlFormatType.XDataBind = ddlFormatType.GetBPMBindingString(d1Table);
        hidFormatName.XDataBind = hidFormatName.GetBPMBindingString(d1Table);
        txtQty.XDataBind = txtQty.GetBPMBindingString(d1Table);
        dtpNeedDate.XDataBind = dtpNeedDate.GetBPMBindingString(d1Table);
        dtpReturnDate.XDataBind = dtpReturnDate.GetBPMBindingString(d1Table);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(d1Table);

        txtQty.HiddenExpress = string.Format("javascript('IsNaN',{0})", txtQty.XDataBind);

        hidDocName.Express = string.Format("javascript('DocNoValueChange',{0})", ddlDocNo.XDataBind);
        hidDocName.HiddenExpress = string.Format("javascript('DocNoValueChange',{0})", ddlDocNo.XDataBind);
        hidDocType.Express = string.Format("javascript('DocTypeValueChange',{0})", ddlDocNo.XDataBind);
        hidDocType.HiddenExpress = string.Format("javascript('DocTypeValueChange',{0})", ddlDocNo.XDataBind);
        hidIsPersonal.Express = string.Format("javascript('IsPersonalValueChange',{0})", ddlDocNo.XDataBind);
        hidIsPersonal.HiddenExpress = string.Format("javascript('IsPersonalValueChange',{0})", ddlDocNo.XDataBind);
        hidFormatName.Express = string.Format("javascript('FormatTypeValueChange',{0})", ddlFormatType.XDataBind);
        hidFormatName.HiddenExpress = string.Format("javascript('FormatTypeValueChange',{0})", ddlFormatType.XDataBind);
        hidNeedSeal.HiddenExpress = string.Format("javascript('NeedSealValueChange',{0})", chkIsNeed.XDataBind);

        var doc = srv.GetDoc(LoginUser.CoCode);
        ddlDocNo.Items.Add(new ListItem("",""));
        foreach(var item in doc)
        {
            ListItem listitem = new ListItem(item.DocName, item.DocNo);
            listitem.Attributes.Add("doctype", item.DocType);
            listitem.Attributes.Add("ispersonal", item.IsPersonal);
            listitem.Attributes.Add("titlekey", item.TitleKey);
            ddlDocNo.Items.Add(listitem);
        }
        var docclass = srv.GetDocClass(LoginUser.CoCode);
        foreach (var item in docclass)
        {
            hidGroupForm.Text = item.GroupForm;
            hidIsShowDocClass.Text = item.IsShowDocClass;
            hidDocClassOptions.Text = item.DocClassOptions;
            hidIsShowSeal.Text = item.IsShowSeal;
            var formattype = item.FormatOptions.Split(';');
            foreach (var type in formattype)
            {
                var typeitem = type.Split('_');
                var formattypeval = typeitem[0];
                var formmattypetext = typeitem[1];
                ddlFormatType.Items.Add(new ListItem(formmattypetext, formattypeval));
            }

            if (item.IsShowDocClass.Equals("Y"))
            {
                divDocClass.Visible = true;
                if (!string.IsNullOrEmpty(item.DocClassOptions))
                {
                    var docclassoptons = item.DocClassOptions.Split(';');
                    foreach (var text in docclassoptons)
                    {
                        var textitem = text.Split('_');
                        rblDocClass.Items.Add(new ListItem(textitem[1], textitem[0]));
                    }
                    lblReturnDateStar.Visible = true;
                    lblReturnDateTitle.Visible = true;
                    dtpReturnDate.Visible = true;
                    #region RadioButton切換動態組成下拉選項的作法(先保留)
                    //ddlDocNo.HiddenExpress = string.Format("javascript('showDoc',{0},'{1}')", rblDocClass.XDataBind,doc);
                    #endregion
                    lblReturnDateStar.HiddenExpress = string.Format("javascript('showReturnDate',{0},{1})", rblDocClass.XDataBind, ddlDocNo.XDataBind);
                    lblReturnDateTitle.HiddenExpress = string.Format("javascript('showReturnDate',{0},{1})", rblDocClass.XDataBind, ddlDocNo.XDataBind);
                    dtpReturnDate.HiddenExpress = string.Format("javascript('showReturnDate',{0},{1})", rblDocClass.XDataBind, ddlDocNo.XDataBind);
                    txtQty.DisableExpress = string.Format("javascript('showQty',{0})", rblDocClass.XDataBind);
                }
            }

            if (item.IsMultiSelect.Equals("Y"))
            {
                tfootadd.Visible = true;
            }

            if (!item.IsShowSeal.Equals("Y"))
            {
                thShowSeal.Visible = false;
            }

            if (!thContent.Visible && !thShowSeal.Visible)
            {
                thDelete.Visible = false;
                thGno.Visible = false;
            }
        }
        foreach (ListItem listItem in rblDocClass.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform021_DocClass_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in ddlFormatType.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform021_FormatType_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in ddlDocNo.Items)
        {
            if (!string.IsNullOrEmpty(listItem.Attributes["titlekey"]))
                listItem.Text = PageLangs.Get(listItem.Attributes["titlekey"], listItem.Text);
        }
        hidGroupForm.XDataBind = hidGroupForm.GetBPMBindingString(masterTable);
        hidIsShowDocClass.XDataBind = hidIsShowDocClass.GetBPMBindingString(masterTable);
        hidDocClassOptions.XDataBind = hidDocClassOptions.GetBPMBindingString(masterTable);
        hidIsShowSeal.XDataBind = hidIsShowSeal.GetBPMBindingString(masterTable);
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
        .RowStyle{
            margin-top:160px;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="C"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <aspxform:XTextBox ID="hidGroupForm" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidIsShowDocClass" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidDocClassOptions" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidIsShowSeal" runat="server" HiddenInput="true"></aspxform:XTextBox>
                    </div>
                     <table class="table table-bordered" id="tableD1" runat="server">
                        <thead class="table-secondary">
                            <tr>
                                <th class="TBborder" style="width:100px;" id="thGno" runat="server">
                                </th>
                                <th class="pt-0 pl-0 pb-0 pr-0">
                                    <div class="row TBborder" id="thContent" runat="server">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <%=PageLangs.Get("EForm021_ApproveType", "簽核類別")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <uc3:ucApproveType ID="uctApproveType" runat="server" ReadOnly="false" />
                                        </div>
                                    </div>
                                    <div class="row TBborder" id="thShowSeal" runat="server">
                                        <div class="col-2 Title bg-gray">
                                            <%=PageLangs.Get("EForm021_NeedSeal", "用印需求")%>
                                        </div>
                                        <div class="col-10 ContentB tr-box AlignL pl-3">
                                            <aspxform:XCheckBox ID="chkIsNeed" runat="server" ReadOnly="false" />
                                            <aspxform:XTextBox ID="hidNeedSeal" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                </th>
                                <th class="TBborder" style="width:100px;" id="thDelete" runat="server">
                                </th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="TBborder bg-yellow" style="width:100px;"><div class="Title RowStyle"><aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></div></td>
                                <td class="pt-0 pl-0 pb-0 pr-0">
                                    <div id="divDocClass" class="row TBborder" runat="server" visible="false">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <%=PageLangs.Get("EForm021_IsShowDocClass", "文件類型")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XRadioButtonList ID="rblDocClass" runat="server" RepeatDirection="Horizontal">
                                            </aspxform:XRadioButtonList>
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <%=PageLangs.Get("EForm021_Doc", "申請種類")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XDropDownList ID="ddlDocNo" runat="server"></aspxform:XDropDownList>
                                            <aspxform:XTextBox ID="hidDocName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            <aspxform:XTextBox ID="hidDocType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            <aspxform:XTextBox ID="hidIsPersonal" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <%=PageLangs.Get("EForm021_FormatType", "格式")%>
                                        </div>
                                        <div class="col-4 ContentB">
                                            <aspxform:XDropDownList ID="ddlFormatType" runat="server"></aspxform:XDropDownList>
                                            <aspxform:XTextBox ID="hidFormatName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        </div>
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <%=PageLangs.Get("EForm021_Qty", "份數")%>
                                        </div>
                                        <div class="col-4 ContentB">
                                            <aspxform:XTextBox ID="txtQty" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <aspxform:XLabel ID="lblNeedDateTitle" runat="server"></aspxform:XLabel>
                                        </div>
                                        <div class="col-4 ContentB">
                                            <aspxform:XDateTimePicker ID="dtpNeedDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                        </div>
                                        <div class="col-2 Title">
                                            <aspxform:XLabel ID="lblReturnDateStar" CssClass="font-red" runat="server" Text="*" Visible="false"></aspxform:XLabel>
                                            <aspxform:XLabel ID="lblReturnDateTitle" runat="server" Visible="false"></aspxform:XLabel>
                                        </div>
                                        <div class="col-4 ContentB">
                                            <aspxform:XDateTimePicker ID="dtpReturnDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Visible="false" />
                                        </div>
                                    </div>
                                    <div class="row TBborder">
                                        <div class="col-2 Title bg-gray">
                                            <span class="font-red">*</span>
                                            <%=PageLangs.Get("EForm021_Remark", "用途說明")%>
                                        </div>
                                        <div class="col-10 ContentB">
                                            <aspxform:XTextBox ID="txtRemark" runat="server" Rows="6" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                        </div>
                                    </div>                                    
                                </td>
                                <td class="TBborder" style="width:100px;">
                                    <div class="Title RowStyle">
                                        <button class="btn btn-danger" style="height:38px;" type="button" onclick="delD1Row(this);"><%=PageLangs.Get("EForm021_DelApply", "刪除")%></button>
                                    </div>
                                </td>
                            </tr>                           
                         </tbody>
                         <tfoot>
                             <tr id="tfootadd" runat="server" visible="false"><td colspan="3"><button class="btn btn-secondary text-start" type="button" onclick="addD1Row();"><%=PageLangs.Get("EForm021_AddApply", "新增申請")%></button></td></tr>
                        </tfoot>
                    </table>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" HasOption="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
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
                <input type="hidden" id="hidIsShowApproveType" runat="server" />
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
            return applyDoTransaction(data);
		}

		TOPCO.FnBeforeSubmit = function (data) {
            return applyDoTransaction(data);
		}
		
        TOPCO.FnsReady.push(function () {
            //初始化設定
            var frm021 = agent.FormTablesByName.FRM021.Rows[0];

            if (frm021["NeedSeal"] == "Y") {
                $("input[name = 'chkIsNeed']").prop("checked", true);
            }
            else {
                $("input[name = 'chkIsNeed']").prop("checked", false);
            }

            
            var rows = agent.FormTablesByName['FRM021_D1'].Rows;

            //明細數量大於1個時
            if (rows.length > 1) {
                $('#tableD1 tr:eq(1) div button').parent().parent().removeClass('d-none');
                $('#tableD1 tr:eq(1) div button').parent().parent().parent().find('td').first().removeClass('d-none');

                $('#thDelete').removeClass('d-none');
                $('#tableD1 tr:eq(2) div button').parent().parent().removeClass('d-none');
                /*$('#tableD1 tr:eq(2) div button').addClass('d-none');*/
                $('#thGno').removeClass('d-none');
                $('#tableD1 tr:eq(2) div button').parent().parent().parent().find('td').first().removeClass('d-none');
            }
            else {
                $('#tableD1 tr:eq(1) div button').parent().parent().addClass('d-none');
                $('#tableD1 tr:eq(1) div button').parent().parent().parent().find('td').first().addClass('d-none');

                $('#thDelete').addClass('d-none');
                $('#tableD1 tr:eq(2) div button').parent().parent().addClass('d-none');
                $('#thGno').addClass('d-none');
                $('#tableD1 tr:eq(2) div button').parent().parent().parent().find('td').first().addClass('d-none');
            }
            TOPCO.lockRejectForm();
        });

            validateMsg = {
                uctApproveTypeValue: '<%= PageLangs.Get("eform021_validate_uctApproveType","請選擇簽核類別！") %>',
                uctProjValue: '<%= PageLangs.Get("eform021_validate_uctProj","請選擇專案案號！") %>',
                rblDocClassValue: '<%= PageLangs.Get("eform021_validate_rblDocClass","文件類型為必填！") %>',
                ddlDocNoValue: '<%= PageLangs.Get("eform021_validate_ddlDocNo","申請種類為必填！") %>',
                txtQtyValue: '<%= PageLangs.Get("eform021_validate_txtQty","份數為必填！") %>',
                txtQtyErrorValue: '<%= PageLangs.Get("eform021_validate_txtQtyError0","請輸入大於0的數字！") %>',
                txtQtyIsNaNValue: '<%= PageLangs.Get("eform021_validate_txtQtyError","份數需為數字！") %>',
                dtpNeedDateValue: '<%= PageLangs.Get("eform021_validate_dtpNeedDate","需用日期為必填！") %>',
                dtpNeedDateErrorValue: '<%= PageLangs.Get("eform021_validate_dtpNeedDateError","需用日期需大於等於系統日！") %>',
                dtpReturnDateValue: '<%= PageLangs.Get("eform021_validate_dtpReturnDate","預計歸還日期為必填！") %>',
                dtpReturnDateErrorValue: '<%= PageLangs.Get("eform021_validate_dtpReturnDateError","預計歸還日期需大於等於系統日！") %>',
                txtRemarkValue: '<%= PageLangs.Get("eform021_validate_txtRemark","用途說明為必填！") %>',
                DocTypeValue: '<%= PageLangs.Get("eform021_validate_DocType","因為核准主管層級有所不同，申請類型選擇「法人身份」時，請勿再選擇其他種類的申請類型！") %>',
            };
        </script>
    </form>
</body>
</html>
