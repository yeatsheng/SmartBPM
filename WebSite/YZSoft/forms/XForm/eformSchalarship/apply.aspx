<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRMSchalarship";
        var srv = new FRMSchalarshipService(_dbSrv);
        var formName = PageLangs.Get("EFormName_Schalarship", "教育獎助學金申請表");
        Title = formName;
        uceFormHeader.FormName = formName;

        var formData = GetFormData<FormSchalarshipData>();
        rblApplyGroup.XDataBind = rblApplyGroup.GetBPMBindingString(masterTable);
        txtDepartment.XDataBind = txtDepartment.GetBPMBindingString(masterTable);
        txtEmployeeID.XDataBind = txtEmployeeID.GetBPMBindingString(masterTable);
        txtEmployeeName.XDataBind = txtEmployeeName.GetBPMBindingString(masterTable);
        dtpFirstDayOfWork.XDataBind = dtpFirstDayOfWork.GetBPMBindingString(masterTable);
        txtSalaryBank.XDataBind = txtSalaryBank.GetBPMBindingString(masterTable);
        txtSalaryAccount.XDataBind = txtSalaryAccount.GetBPMBindingString(masterTable);
        txtRelationship.XDataBind = txtRelationship.GetBPMBindingString(masterTable);
        txtEligibleApplicantName.XDataBind = txtEligibleApplicantName.GetBPMBindingString(masterTable);
        txtSchool.XDataBind = txtSchool.GetBPMBindingString(masterTable);
        txtSchoolDepartment.XDataBind = txtSchoolDepartment.GetBPMBindingString(masterTable);
        txtSchoolGrade.XDataBind = txtSchoolGrade.GetBPMBindingString(masterTable);

        if (Request["tid"] != null)
        {
            hfBpStation.Value = GetBPstation();
        }
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("EFormName_Schalarship", "教育獎助學金申請表")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eformSchalarship.js?202509150001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    
                    </br>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red ">*</span>
                            <%=PageLangs.Get("EFormSchalarship_ApplyGroup", "申請組別")%>
                        </div>
                        <div class="col-10 ContentA">
                            <aspxform:XRadioButtonList ID="rblApplyGroup" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" id="rblApplyGroup_1" type="radio" name="ApplyGroupOptions" Text="幼稚園"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblApplyGroup_2" type="radio" name="ApplyGroupOptions" Text="國小"></asp:ListItem>
                                <asp:ListItem Value="3" id="rblApplyGroup_3" type="radio" name="ApplyGroupOptions" Text="國中"></asp:ListItem>
                                <asp:ListItem Value="4" id="rblApplyGroup_4" type="radio" name="ApplyGroupOptions" Text="高中/職"></asp:ListItem>
                                <asp:ListItem Value="5" id="rblApplyGroup_5" type="radio" name="ApplyGroupOptions" Text="大專"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                    </div>
                    </br>
                    <div class="row TBborder">
                        <div class="col-12 Title bg-gray">
                            <%=PageLangs.Get("EFormSchalarship_Applicant", "申請人")%>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red ">*</span>
                            <%=PageLangs.Get("EFormSchalarship_Department", "部門")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtDepartment" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red ">*</span>
                            <%=PageLangs.Get("EFormSchalarship_EmployeeID", "員工編號")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtEmployeeID" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red ">*</span>
                            <%=PageLangs.Get("EFormSchalarship_EmployeeName", "姓名")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtEmployeeName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red ">*</span>
                            <%=PageLangs.Get("EFormSchalarship_FirstDayOfWork", "到職日")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDateTimePicker ID="dtpFirstDayOfWork" BorderWidth=1 CssClass="w-100" BorderColor=#DCDCDC runat=server ></aspxform:XDateTimePicker>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red ">*</span>
                            <%=PageLangs.Get("EFormSchalarship_SalaryAccount", "薪資帳號")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XTextBox ID="txtSalaryBank" runat="server" CssClass="w-2" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>-
                            <aspxform:XTextBox ID="txtSalaryAccount" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                        </div>
                    </div>
                    
                    </br>
                    <div class="row TBborder">
                        <div class="col-12 Title bg-gray">
                            <%=PageLangs.Get("EFormSchalarship_EligibleApplicant", "獎勵對象")%>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red ">*</span>
                            <%=PageLangs.Get("EFormSchalarship_Relationship", "關係")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtRelationship" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red ">*</span>
                            <%=PageLangs.Get("EFormSchalarship_EligibleApplicantName", "姓名")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtEligibleApplicantName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red ">*</span>
                            <%=PageLangs.Get("EFormSchalarship_School", "學校")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="txtSchool" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red ">*</span>
                            <%=PageLangs.Get("EFormSchalarship_SchoolDepartment", "科系")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="txtSchoolDepartment" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red ">*</span>
                            <%=PageLangs.Get("EFormSchalarship_SchoolGrade", "年級")%>
                        </div>
                        <div class="col-2 ContentA AlignL">
                            <aspxform:XTextBox ID="txtSchoolGrade" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                        </div>
                    </div>


                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false" />
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
                        </br>
                        <p class="ListText font-red"><%= PageLangs.Get("eformSchalarship_label_Transcript","1. 上、下學期成績單各一份或是全學年之學業、品德（操行）成績單影本。") %></p>
                        <p class="ListText font-red"><%= PageLangs.Get("eformSchalarship_label_PaymentProof","2. 幼稚園組提供學雜費繳費證明。") %></p>
                        <p class="ListText font-red"><%= PageLangs.Get("eformSchalarship_label_Household","3. 戶口名簿影本乙份。") %></p>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <h2 class="SubTitle"><%= PageLangs.Get("eformSchalarship_label_SubTitle","注意事項：") %></h2>
                        <p class="ListText font-red"><%= PageLangs.Get("eformSchalarship_label_ListText1","1. 崇越集團：崇越、建越、建越台中、群越、敏盛、嘉益能源。") %></p>
                        <p class="ListText font-red"><%= PageLangs.Get("eformSchalarship_label_ListText2","2. 獎勵對象為崇越集團任職滿三年(含)以上之正職員工子女。") %></p>
                        <p class="ListText font-red"><%= PageLangs.Get("eformSchalarship_label_ListText3","3. 學習延修、軍警校、推廣教育、空中大學、在職專班及私立國際學校學生，不列入獎勵對象。") %></p>
                        <p class="ListText font-red"><%= PageLangs.Get("eformSchalarship_label_ListText4","4. 採一人一表分開申請，以利文件審核作業與資料歸檔。") %></p>
                        <p class="ListText font-red"><%= PageLangs.Get("eformSchalarship_label_ListText5","5. 部分國小、國中、高中未有明確總平均分數，僅有各科等第-優、甲、乙、丙、丁，優等以95分計，甲等以85分計，乙等以75分計，丙等以65分計，丁等以55分計。") %></p>
                        <p class="ListText font-red"><%= PageLangs.Get("eformSchalarship_label_ListText6","6. 夫妻均任職於崇越集團者，申請子女獎助學金時，應擇定一人為申請人。") %></p>
                        <p class="ListText font-red"><%= PageLangs.Get("eformSchalarship_label_ListText7","7. 如於頒獎時離職，即取消領獎資格。") %></p>
                        <p class="ListText font-red"><%= PageLangs.Get("eformSchalarship_label_ListText8","8. 申請期間為每年9月1日至9月30日止。") %></p>
                        <p class="ListText font-red"><%= PageLangs.Get("eformSchalarship_label_ListText9","9. 如有虛報或冒領者，除將已領獎助學金在申請人的薪資內扣回，並取消日後申請各項獎助學金資格。") %></p>

                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" HasSave="True"/>
                    </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
                <input type="hidden" id="hfTempDataDid" runat="server">
                <input type="hidden" id="hfTempData" runat="server">
                <input type="hidden" id="hfDataPid" runat="server">
                <input type="hidden" id="hfDataTid" runat="server">
                <input type="hidden" id="hfIsReject" runat="server">
                <input type="hidden" id="hfBpStation" runat="server">
                <input type="hidden" id="hidActuallyHireDate" runat="server">
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>       
    </form>

    <script type="text/javascript">

        TOPCO.FnBeforeDraft = function (data) {
            return applyDoTransaction(data);
        }

        TOPCO.FnBeforeSubmit = function (data) {
            return applyDoTransaction(data);
        }

        TOPCO.FnsReady.push(function () {
            //表單載入後事件
            checkPermission();
            TOPCO.lockRejectForm();//退件後會將所有欄位(BPM控件)設定為唯讀

        });
        valueText = {
            titleFolioText: '<%= PageLangs.Get("eformSchalarship_titleFolioText", "教育獎助學金申請表")%>',
        };
        //必填欄位
        validateMsg = {
            txtDepartmentValue: '<%= PageLangs.Get("eformSchalarship_txtDepartmentValue","公司部門必填")%>',
            txtEmployeeIDValue: '<%= PageLangs.Get("eformSchalarship_txtEmployeeIDValue","員工編號必填")%>',
            txtEmployeeNameValue: '<%= PageLangs.Get("eformSchalarship_txtEmployeeNameValue","員工姓名必填")%>',
            dtpFirstDayOfWorkValue: '<%= PageLangs.Get("eformSchalarship_dtpFirstDayOfWorkValue","到職日必填")%>',
            txtSalaryBankValue: '<%= PageLangs.Get("eformSchalarship_txtSalaryBankValue","銀行類別必填")%>',
            txtSalaryAccountValue: '<%= PageLangs.Get("eformSchalarship_txtSalaryAccountValue","銀行帳號必填")%>',
            txtRelationshipValue: '<%= PageLangs.Get("eformSchalarship_txtRelationshipValue","獎勵對象關係必填")%>',
            txtEligibleApplicantNameValue: '<%= PageLangs.Get("eformSchalarship_txtEligibleApplicantNameValue","獎勵對象姓名必填")%>',
            txtSchoolValue: '<%= PageLangs.Get("eformSchalarship_txtSchoolValue","學校必填")%>',
            txtSchoolDepartmentValue: '<%= PageLangs.Get("eformSchalarship_txtSchoolDepartmentValue","科系必填")%>',
            txtSchoolGradeValue: '<%= PageLangs.Get("eformSchalarship_txtSchoolGradeValue","年級必填")%>',
            uceFormFileUploadValue: '<%= PageLangs.Get("eformSchalarship_uceFormFileUploadValue", "附件未上傳或缺漏！")%>',
            PermissionsErrorDateValue: '<%= PageLangs.Get("eformSchalarship_PermissionsErrorDateValue","非表單開啟時間(9月1日至9月30日)。")%>',
            PermissionsError1Value: '<%= PageLangs.Get("eformSchalarship_PermissionsError1Value","非崇越、建越、建越台中、群越、敏盛、嘉益能源員工無法使用表單。")%>',
            PermissionsError2Value: '<%= PageLangs.Get("eformSchalarship_PermissionsError2Value","您申請資格未符合年資滿三年之正職員工。")%>'
        };
    </script>

</body>
</html>