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
        var formData = GetFormData<Form212Data>();
        var masterTable = "FRM212";
        var srv = new FRM212Service(_dbSrv);
        var bpStation = GetBPstation();
        var cocode = LoginUser.CoCode;

        if (formData != null)
        {
            if (formData.APP_EFORM_COMMON.IsBatchHandler == true)
            {
                hidIsBatchHandler.Text = "true";
                uceFormApply.HasSave = true;
                uceFormApply.HasApprove = false;
                lblEmp.Visible = true;
                lblCt_sdate.Visible = true;
                lblCt_edate.Visible = true;
                lblEmp.XDataBind = lblEmp.GetBPMBindingString(masterTable);
                lblCt_sdate.XDataBind = lblCt_sdate.GetBPMBindingString(masterTable);
                lblCt_edate.XDataBind = lblCt_edate.GetBPMBindingString(masterTable);
            }
            else
            {
                atcEmp.Visible = true;
                spanemp.Visible = true;
                spanctdate.Visible = true;
                divCt_sdate.Visible = true;
                divCt_edate.Visible = true;
            }
            cocode = formData.APP_EFORM_COMMON.Cocode;
        }
        else
        {
            atcEmp.Visible = true;
            spanemp.Visible = true;
            spanctdate.Visible = true;
            divCt_sdate.Visible = true;
            divCt_edate.Visible = true;
        }

        uceFormHeader.FormName = PageLangs.Get("EFormName_212", "劳动合同续签确认单");
        lblEmpTitle.Text = PageLangs.Get("eform212_Emp", "姓名");
        lblCtDateTitle.Text = PageLangs.Get("eform212_CtDate", "合同期限");
        lblSignTimesTitle.Text = PageLangs.Get("eform212_SignTimes", "续签次数");
        lblSignTimes1.Text = PageLangs.Get("eform212_SignTimes1", "现已即将届满，请贵部确认是否续签(第 ");
        lblSignTimes2.Text = PageLangs.Get("eform212_SignTimes2", " 次签订)，以利后续作业");
        lblTo.Text = " ~ ";

        atcEmp.XDataBindText = atcEmp.GetBPMBindingString(tableName: masterTable, colName: "Emp");
        atcEmp.XDataBindValue = atcEmp.GetBPMBindingString(tableName: masterTable, colName: "EmpNo");
        lblDeptName.XDataBind = lblDeptName.GetBPMBindingString(masterTable);
        lblDutyScript.XDataBind = lblDutyScript.GetBPMBindingString(masterTable);
        ddlSignTimes.XDataBind = ddlSignTimes.GetBPMBindingString(masterTable);
        hidEmpNo.XDataBind = hidEmpNo.GetBPMBindingString(masterTable);
        hidEmpName.XDataBind = hidEmpName.GetBPMBindingString(masterTable);
        hidDeptNo.XDataBind = hidDeptNo.GetBPMBindingString(masterTable);
        hidCt_sdate.XDataBind = hidCt_sdate.GetBPMBindingString(masterTable);
        hidCt_edate.XDataBind = hidCt_edate.GetBPMBindingString(masterTable);
        atcEmp.DataSource = srv.GetEmp(cocode);

        if (Request["tid"] != null)
        {
            hidBpStation.Value = bpStation;
        }

        foreach (AutoCompleteColumn column in atcEmp.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm212_Emp_{0}", column.BaseFieldName), column.Title);
        }

    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("EFormName_212", "劳动合同续签确认单")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform212.min.js?20241127001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <span id="spanemp" class="font-red" runat="server" visible="false">*</span>
                            <aspxform:XLabel ID="lblEmpTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-4 ContentB">
                             <cc1:AutoComplete ID="atcEmp" runat="server" ValueField="empno" TextField="co_empno_namec" SearchField="empno,empnamec,deptabbv" Visible="false" OnClientSelectedValueChanged="atcEmpOnChange">
                                <Columns>
                                    <cc1:AutoCompleteColumn BaseFieldName="deptabbv" Title="部門名稱" />
                                    <cc1:AutoCompleteColumn BaseFieldName="empno" Title="工號" />
                                    <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="姓名" />
                                </Columns>
                            </cc1:AutoComplete>
                            <aspxform:XLabel ID="lblEmp" runat="server" Visible="false"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidIsBatchHandler" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidEmpNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidEmpName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform212_Dept", "部门")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblDeptName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform212_DutyScript", "职称")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblDutyScript" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span id="spanctdate" class="font-red" runat="server" visible="false">*</span>
                            <aspxform:XLabel ID="lblCtDateTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-4 ContentB">
                            <div id="divCt_sdate" runat="server" class="DateChange DateElement" visible="false">
                                <span class="datepicker-toggle">
                                    <span class="datepicker-toggle-button"></span>
                                    <input id="dtpCt_sdate" type="date" class="datepicker-input" show-button-bar="false" onchange="SetSDate(this)">
                                </span>
                            </div>
                            <aspxform:XLabel ID="lblCt_sdate" runat="server" Visible="false"></aspxform:XLabel>   
                            <aspxform:XLabel ID="lblTo" runat="server"></aspxform:XLabel>
                            <div id="divCt_edate" runat="server" class="DateChange DateElement" visible="false">
                                <span class="datepicker-toggle">
                                    <span class="datepicker-toggle-button"></span>
                                    <input id="dtpCt_edate" type="date" class="datepicker-input" show-button-bar="false" onchange="SetEDate(this)">
                                </span>
                            </div>
                            <aspxform:XLabel ID="lblCt_edate" runat="server" Visible="false"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidCt_sdate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidCt_edate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                     <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblSignTimesTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblSignTimes1" runat="server"></aspxform:XLabel>
                            <div style="width: 5%;">
                                <aspxform:XDropDownList ID="ddlSignTimes" runat="server" CssClass="w-100">
                                    <asp:ListItem Value="" Text=""></asp:ListItem>
                                    <asp:ListItem Value="1" Text="1"></asp:ListItem>
                                    <asp:ListItem Value="2" Text="2"></asp:ListItem>
                                    <asp:ListItem Value="3" Text="3"></asp:ListItem>
                                </aspxform:XDropDownList>
                            </div>
                            <aspxform:XLabel ID="lblSignTimes2" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="mt-4">
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <div class="col-12">
                            <h2 class="SubTitle"><%=PageLangs.Get("eform212_Desc", "注意事项")%>：
                            </h2>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform212_Exp1", "1.依劳动合同法规定，除劳动者自行提出签订固定期限劳动合同的情况外，与劳动者连续订立二次固定期限劳动合同，第三次起续签须为无固定期限劳动合同。")%>
                            </p>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform212_Exp2", "2.依劳动合同法规定，企业不续签合同需给予员工经济赔偿金。")%>
                            </p>
                        </div>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>                    
                </div>
            </section>
            <footer>
            </footer>
            <div>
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
            if ($('#hidIsBatchHandler input').val() != 'true')
                TOPCO.lockRejectForm();
            else if ($('#hidIsBatchHandler input').val() == 'true') {
                $('#Custom_Approve_XButton').removeClass('d-none');
            }
            $('#dtpCt_sdate').val($('#hidCt_sdate input').val().substr(0, 4) + '-' + $('#hidCt_sdate input').val().substr(4, 2) + '-' + $('#hidCt_sdate input').val().substr(6, 2));
            $('#dtpCt_edate').val($('#hidCt_edate input').val().substr(0, 4) + '-' + $('#hidCt_edate input').val().substr(4, 2) + '-' + $('#hidCt_edate input').val().substr(6, 2));
        });
            validateMsg = {
                EmpValue: '<%= PageLangs.Get("eform212_validate_Emp","请选择姓名") %>',
                SDateValue: '<%= PageLangs.Get("eform212_validate_SDate","请选择合同期限起日") %>',
                EDateValue: '<%= PageLangs.Get("eform212_validate_EDate","请选择合同期限迄日") %>',
                SignTimesValue: '<%= PageLangs.Get("eform212_validate_SignTimes","请选择续签次数") %>',
            };
        </script>
    </form>
</body>
</html>
