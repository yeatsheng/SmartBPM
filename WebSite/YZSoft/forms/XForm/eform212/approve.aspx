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
        var formData = GetFormData<Form212Data>();
        var masterTable = "FRM212";
        var srv = new FRM212Service(_dbSrv);
        var bpStation = GetBPstation();
        var Leaders = srv.GetLeader(formData.FRM212.CoCode, formData.FRM212.EmpNo, formData.FRM212.DeptNo);
        hidLeaders.Text = Leaders;

        uceFormHeader.FormName = PageLangs.Get("EFormName_212", "劳动合同续签确认单");
        lblSignTimes1.Text = PageLangs.Get("eform212_SignTimes1", "现已即将届满，请贵部确认是否续签(第 ");
        lblSignTimes2.Text = PageLangs.Get("eform212_SignTimes2", " 次签订)，以利后续作业");
        lblTo.Text = " ~ ";
        lblYear.Text = PageLangs.Get("eform212_Year", "年");
        lblReSignYN1.Text = PageLangs.Get("eform212_ReSignYN1", "续签");
        lblReSignYN2.Text = PageLangs.Get("eform212_ReSignYN2", "不予续签");
        lblReSignYNTitle.Text = PageLangs.Get("eform212_ReSignYN", "用人单位回覆");
        lblSignTypeTitle.Text = PageLangs.Get("eform212_SignType", "续签类型");
        lblRemarkTitle.Text = PageLangs.Get("eform212_Remark", "说明");

        lblEmp.XDataBind = lblEmp.GetBPMBindingString(masterTable);
        lblDeptName.XDataBind = lblDeptName.GetBPMBindingString(masterTable);
        lblDutyScript.XDataBind = lblDutyScript.GetBPMBindingString(masterTable);
        lblCt_sdate.XDataBind = lblCt_sdate.GetBPMBindingString(masterTable);
        lblCt_edate.XDataBind = lblCt_edate.GetBPMBindingString(masterTable);
        lblSignTimes.XDataBind = lblSignTimes.GetBPMBindingString(masterTable);
        hidReSignYN.XDataBind = hidReSignYN.GetBPMBindingString(masterTable);
        ddlSignYears.XDataBind = ddlSignYears.GetBPMBindingString(masterTable);
        ddlSignType.XDataBind = ddlSignType.GetBPMBindingString(masterTable);
        hidSignTypeName.XDataBind = hidSignTypeName.GetBPMBindingString(masterTable);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);
        uctRemark.XDataBind = uctRemark.GetBPMBindingString(masterTable);
        hidCoCode.XDataBind = hidCoCode.GetBPMBindingString(masterTable);
        hidEmpNo.XDataBind = hidEmpNo.GetBPMBindingString(masterTable);
        hidFormInstID.XDataBind = hidFormInstID.GetBPMBindingString(masterTable);
        hidDeptNo.XDataBind = hidDeptNo.GetBPMBindingString(masterTable);
        hidSignType.XDataBind = hidSignType.GetBPMBindingString(masterTable);

        if (Request["tid"] != null)
        {
            hidBpStation.Value = bpStation;
        }

        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }

        if (bpStation.Equals("C"))
        {
            if (Leaders.Contains(LoginUser.UserID))
            {
                spanresign.Visible = true;
                spansigntype.Visible = true;
                spanremark.Visible = true;
                ddlSignType.Visible = true;
                txtRemark.Visible = true;
                ReSignYN1.Checked = true;
                hidSignTypeName.HiddenExpress = string.Format("javascript('SignTypeValueChange',{0})", ddlSignType.XDataBind);
                ddlSignType.HiddenExpress = string.Format("javascript('SignYearsValueChange1',{0})", ddlSignYears.XDataBind);
            }
            else
            {
                lblSignTypeName.Visible = true;
                uctRemark.Visible = true;
                ReSignYN1.Disabled = true;
                ReSignYN2.Disabled = true;
                ddlSignYears.DisableExpress = string.Format("javascript('SignYearsValueChange',{0})", ddlSignYears.XDataBind);
                lblSignTypeName.HiddenExpress = string.Format("javascript('SignTypeNameValue',{0})", hidSignTypeName.XDataBind);
            }
        }
        else
        {
            lblSignTypeName.Visible = true;
            uctRemark.Visible = true;
            ReSignYN1.Disabled = true;
            ReSignYN2.Disabled = true;
            ddlSignYears.DisableExpress = string.Format("javascript('SignYearsValueChange',{0})", ddlSignYears.XDataBind);
            lblSignTypeName.HiddenExpress = string.Format("javascript('SignTypeNameValue',{0})", hidSignTypeName.XDataBind);
        }

        foreach (ListItem listItem in ddlSignYears.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform212_SignYears_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in ddlSignType.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform212_SignType_{0}", listItem.Value), listItem.Text);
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
    <script src="../../scripts/eForm/eform212.min.js?20241224002"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform212_Emp", "姓名")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblEmp" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidIsBatchHandler" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidEmpNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidFormInstID" runat="server" HiddenInput="true"></aspxform:XTextBox>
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
                            <%=PageLangs.Get("eform212_CtDate", "合同期限")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblCt_sdate" runat="server"></aspxform:XLabel>   
                            <aspxform:XLabel ID="lblTo" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblCt_edate" runat="server"></aspxform:XLabel>                          
                        </div>
                    </div>
                     <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform212_SignTimes", "续签次数")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblSignTimes1" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblSignTimes" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblSignTimes2" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder mt-4">
                        <div class="row TBborder">
                            <div class="col-12 Title bg-gray">
                                <%=PageLangs.Get("eform212_SignC", "用人主管确认事项")%>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span id="spanresign" class="font-red" runat="server" visible="false">*</span>
                            <aspxform:XLabel ID="lblReSignYNTitle" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidLeaders" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-1 Title">
                            <input type="radio" id="ReSignYN1" name="SignYN" value="Y" runat="server" onclick="check(this)" />
                            <aspxform:XLabel ID="lblReSignYN1" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidReSignYN" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title">
                            <div style="width: 60%;">
                                <aspxform:XDropDownList ID="ddlSignYears" runat="server" CssClass="w-100">
                                    <asp:ListItem Value="" Text=""></asp:ListItem>
                                    <asp:ListItem Value="1" Text="1"></asp:ListItem>
                                    <asp:ListItem Value="2" Text="2"></asp:ListItem>
                                    <asp:ListItem Value="3" Text="3"></asp:ListItem>
                                    <asp:ListItem Value="4" Text="4"></asp:ListItem>
                                    <asp:ListItem Value="5" Text="5"></asp:ListItem>
                                    <asp:ListItem Value="6" Text="6"></asp:ListItem>
                                    <asp:ListItem Value="7" Text="7"></asp:ListItem>
                                    <asp:ListItem Value="0" Text="无固定期"></asp:ListItem>
                                </aspxform:XDropDownList>
                            </div>
                            <aspxform:XLabel ID="lblYear" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-1 Title">
                            <input type="radio" id="ReSignYN2" name="SignYN" value="N" runat="server" onclick="check(this)"/>
                            <aspxform:XLabel ID="lblReSignYN2" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span id="spansigntype" class="font-red" runat="server" visible="false">*</span>
                            <aspxform:XLabel ID="lblSignTypeTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XDropDownList ID="ddlSignType" runat="server" CssClass="w-100" Visible="false">
                                <asp:ListItem Value="" Text=""></asp:ListItem>
                                <asp:ListItem Value="Y" Text="固定期间"></asp:ListItem>
                                <asp:ListItem Value="N" Text="非固定期间"></asp:ListItem>
                            </aspxform:XDropDownList>
                            <aspxform:XLabel ID="lblSignTypeName" runat="server" Visible="false"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidSignTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidSignType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span id="spanremark" class="font-red" runat="server" visible="false">*</span>
                            <aspxform:XLabel ID="lblRemarkTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRemark" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" Visible="false"></aspxform:XTextBox>
                            <uc3:ucHtmlText ID="uctRemark" runat="server" Visible="false" />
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
		};

		TOPCO.FnBeforeSubmit = function (data) {
            return applyDoTransaction(data);
		};
		
		TOPCO.FnsReady.push(function () {
            $('#divRecedeBack').hide();

            var resignyn = $('#hidReSignYN input').val();
            if (resignyn !== '' && resignyn !== undefined) {
                if (resignyn === 'Y') {
                    $('#ReSignYN1').attr('checked', true);
                    $('#spanresign').show();
                    $('#spansigntype').show();
                }
                else {
                    $('#ReSignYN2').attr('checked', true);
                    $('#spanresign').hide();
                    $('#spansigntype').hide();
                }
            }
            else {
                $('#hidReSignYN input').val('Y');
            }
        });
            TOPCO.FnBeforeRecede = function (data) {
                //退件到核決層級第一位簽核人
                $('#divRecedeBack').find('select option:first').prop('selected', true);
            };
            validateMsg = {
                ReSignYNValue: '<%= PageLangs.Get("eform212_validate_ReSignYN","请选择用人单位回覆") %>',
                SignYearsValue: '<%= PageLangs.Get("eform212_validate_SignYears","请选择用人单位回覆續簽几年") %>',
                SignTypeValue: '<%= PageLangs.Get("eform212_validate_SignType","请选择续签类型") %>',
                RemarkValue: '<%= PageLangs.Get("eform212_validate_Remark","请输入说明") %>',
            };
        </script>
    </form>
</body>
</html>
