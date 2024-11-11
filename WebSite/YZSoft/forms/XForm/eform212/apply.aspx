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

        if (formData != null)
        {
            if (formData.APP_EFORM_COMMON.IsBatchHandler == true)
            {
                hidIsBatchHandler.Text = "true";
                lblEmp.Visible = true;
                lblCt_sdate.Visible = true;
                lblCt_edate.Visible = true;
            }
        }
        atcEmp.Visible = true;
        dtpCt_sdate.Visible = true;
        dtpCt_edate.Visible = true;

        uceFormHeader.FormName = PageLangs.Get("EFormName_212", "劳动合同续签确认单");
        lblEmpTitle.Text = PageLangs.Get("eform212_Emp", "姓名");
        lblCtDateTitle.Text = PageLangs.Get("eform212_CtDate", "合同期限");
        lblSignTimesTitle.Text = PageLangs.Get("eform212_SignTimes", "续签次数");
        lblSignTimes1.Text = PageLangs.Get("eform212_SignTimes1", "现已即将届满，请贵部确认是否续签(第 ");
        lblSignTimes2.Text = PageLangs.Get("eform212_SignTimes2", " 次签订)，以利后续作业");
        lblTo.Text = " ~ ";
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
    <script src="../../scripts/eForm/eform212.js"></script>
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
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblEmpTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-4 ContentB">
                             <cc1:AutoComplete ID="atcEmp" runat="server" ValueField="empno" TextField="co_empno_namec" SearchField="empno,empnamec,cocode,coabbv,deptabbv" Visible="false">
                                <Columns>
                                    <cc1:AutoCompleteColumn BaseFieldName="coabbv" Title="公司名稱" />
                                    <cc1:AutoCompleteColumn BaseFieldName="deptabbv" Title="部門名稱" />
                                    <cc1:AutoCompleteColumn BaseFieldName="empno" Title="工號" />
                                    <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="姓名" />
                                </Columns>
                            </cc1:AutoComplete>
                            <aspxform:XLabel ID="lblEmp" runat="server" Visible="false"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidIsBatchHandler" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm212_Dept", "部门")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblDeptName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm212_DutyScript", "职称")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblDutyScript" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblCtDateTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XDateTimePicker ID="dtpCt_sdate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Visible="false" />
                            <aspxform:XLabel ID="lblCt_sdate" runat="server" Visible="false"></aspxform:XLabel>   
                            <aspxform:XLabel ID="lblTo" runat="server"></aspxform:XLabel>
                            <aspxform:XDateTimePicker ID="dtpCt_edate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Visible="false"  />
                            <aspxform:XLabel ID="lblCt_edate" runat="server" Visible="false"></aspxform:XLabel>                          
                        </div>
                    </div>
                     <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblSignTimesTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblSignTimes1" runat="server"></aspxform:XLabel>
                            <div style="width:5%;"><aspxform:XDropDownList ID="ddlSignTimes" runat="server" CssClass="w-100"></aspxform:XDropDownList></div>
                            <aspxform:XLabel ID="lblSignTimes2" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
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
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
            </footer>
            <div>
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
			//表單載入後事件
        });
        </script>
    </form>
</body>
</html>
