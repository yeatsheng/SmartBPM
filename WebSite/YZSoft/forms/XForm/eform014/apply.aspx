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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/eform014/UcAtcSelectEmp.ascx" TagPrefix="uc3" TagName="UcAtcSelectEmp" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM014";
        var srv = new FRM014Service(_dbSrv);
        var formName = PageLangs.Get("eform014_FormName", "新進員工僱用申請表");
        Title = formName;
        uceFormHeader.FormName = formName;
        var bpStation = GetBPstation();

        hfBpStation.Value = bpStation;


        var cocode = LoginUser.CoCode;
        hfLoginUserCocode.Value = cocode;
        if (cocode == "T" || cocode == "Z")
        {
            chkEducation.Visible = false;
            ddlEducation.Visible = true;
            ddlEducation.SelectedValue = "5"; // 設定預設值為 "不拘"
        }
        else {
            chkEducation.Visible = true;
            ddlEducation.Visible = false;
        }
        // 多國語處理
        //InitializeLang();
        #region lbl欄位多國語

        chkDefectiveItem1.Text = PageLangs.Get("EForm014_ckReport1", "肢障");
        chkDefectiveItem2.Text = PageLangs.Get("EForm014_ckReport2", "視障");
        chkDefectiveItem3.Text = PageLangs.Get("EForm014_ckReport3", "聽語障");
        chkDefectiveItem4.Text = PageLangs.Get("EForm014_ckReport4", "腦性麻痺");
        chkDefectiveItem5.Text = PageLangs.Get("EForm014_ckReport5", "器障");
        chkDefectiveItem6.Text = PageLangs.Get("EForm014_ckReport6", "顏面傷殘");
        XLabel4.Text= PageLangs.Get("EForm014_lblLang1", "順位一");
        XLabel2.Text= PageLangs.Get("EForm014_lblLang2", "順位二");
        XLabel3.Text= PageLangs.Get("EForm014_lblLang3", "順位三");
        XLabel5.Text= PageLangs.Get("EForm014_lblLang4", "英文");
        XLabel6.Text= PageLangs.Get("EForm014_lblLang5", "日文");
        XLabel7.Text= PageLangs.Get("EForm014_lblLang6", "其他");
        chkAttributeItem1.Text = PageLangs.Get("EForm014_AttributeItem1", "創新求變");
        chkAttributeItem2.Text = PageLangs.Get("EForm014_AttributeItem2", "市場敏感");
        chkAttributeItem3.Text = PageLangs.Get("EForm014_AttributeItem3", "策略思考");
        chkAttributeItem4.Text = PageLangs.Get("EForm014_AttributeItem4", "創新求變");
        chkAttributeItem5.Text = PageLangs.Get("EForm014_AttributeItem5", "計畫組織");
        chkAttributeItem6.Text = PageLangs.Get("EForm014_AttributeItem6", "分析判斷");
        chkAttributeItem7.Text = PageLangs.Get("EForm014_AttributeItem7", "邏輯推理");
        //變局管理
        chkAttributeItem8.Text = PageLangs.Get("EForm014_AttributeItem8", "團隊領導");
        chkAttributeItem9.Text = PageLangs.Get("EForm014_AttributeItem9", "應變反應");
        chkAttributeItem10.Text = PageLangs.Get("EForm014_AttributeItem10", "危機處理");
        //工作管理
        chkAttributeItem11.Text = PageLangs.Get("EForm014_AttributeItem11", "時間管理");
        //工作態度
        chkAttributeItem12.Text = PageLangs.Get("EForm014_AttributeItem12", "專業學習");
        chkAttributeItem13.Text = PageLangs.Get("EForm014_AttributeItem13", "主動積極");
        chkAttributeItem14.Text = PageLangs.Get("EForm014_AttributeItem14", "吃苦耐勞");
        chkAttributeItem15.Text = PageLangs.Get("EForm014_AttributeItem15", "負責任");
        chkAttributeItem16.Text = PageLangs.Get("EForm014_AttributeItem16", "遵守約定");
        chkAttributeItem17.Text = PageLangs.Get("EForm014_AttributeItem17", "誠信正直");
        //人際互動
        chkAttributeItem18.Text = PageLangs.Get("EForm014_AttributeItem18", "客戶服務");
        chkAttributeItem19.Text = PageLangs.Get("EForm014_AttributeItem19", "團隊精神");
        chkAttributeItem20.Text = PageLangs.Get("EForm014_AttributeItem20", "人際關係");
        //調適能力
        chkAttributeItem21.Text = PageLangs.Get("EForm014_AttributeItem21", "情緒穩定");
        chkAttributeItem22.Text = PageLangs.Get("EForm014_AttributeItem22", "客戶服務");
        chkAttributeItem23.Text = PageLangs.Get("EForm014_AttributeItem23", "心理健康");
        chkSupervisorExpYears.Text = PageLangs.Get("EForm014_SupervisorExpYears", "需要帶人主管經驗，約");
        XLabel1.Text = PageLangs.Get("EForm014_year", "年");
        XLabel9.Text = PageLangs.Get("EForm014_ExperienceNotes", "相關工作經驗說明：");
        XLabel8.Text = PageLangs.Get("EForm014_year", "年");
        #endregion


        var formData = GetFormData<Form014Data>();
        if (formData != null)
        {

        }

        #region BPM綁定主表資料欄位
        ddlJobType.XDataBind = ddlJobType.GetBPMBindingString(masterTable);
        hidJobTypeName.XDataBind = hidJobTypeName.GetBPMBindingString(masterTable);
        txtNeedQty.XDataBind = txtNeedQty.GetBPMBindingString(masterTable);//需求人數
        txtLeaveEmpName.XDataBind = txtLeaveEmpName.GetBPMBindingString(masterTable);//遞補離職同仁
        rblItem1.XDataBind = rblItem1.GetBPMBindingString(masterTable);
        txtJobAddress.XDataBind = txtJobAddress.GetBPMBindingString(masterTable);//工作地點
        txtAgeS.XDataBind = txtAgeS.GetBPMBindingString(masterTable);
        txtAgeE.XDataBind = txtAgeE.GetBPMBindingString(masterTable);
        rblEmpType.XDataBind = rblEmpType.GetBPMBindingString(masterTable);//正式、約聘
        hidEmpTypeID.XDataBind = hidEmpTypeID.GetBPMBindingString(masterTable);
        rblItem2.XDataBind = rblItem2.GetBPMBindingString(masterTable);
        dtpCT_SDate.XDataBind = dtpCT_SDate.GetBPMBindingString(masterTable);
        dtpCT_EDate.XDataBind = dtpCT_EDate.GetBPMBindingString(masterTable);
        ddlSex.XDataBind = ddlSex.GetBPMBindingString(masterTable);
        txtExperience.XDataBind = txtExperience.GetBPMBindingString(masterTable);
        txtExperienceNotes.XDataBind = txtExperienceNotes.GetBPMBindingString(masterTable);//相關工作經驗說明
        chkSupervisorExpYears.XDataBind = chkSupervisorExpYears.GetBPMBindingString(masterTable);
        hidSupervisorExpYears.XDataBind = hidSupervisorExpYears.GetBPMBindingString(masterTable);
        txtSeniority.XDataBind = txtSeniority.GetBPMBindingString(masterTable);//帶人經驗年資

        txtAbility.XDataBind = txtAbility.GetBPMBindingString(masterTable);
        txtJobScript.XDataBind = txtJobScript.GetBPMBindingString(masterTable);//工作內容
        txtOtherScript.XDataBind = txtOtherScript.GetBPMBindingString(masterTable);//其他條件
        ddlWorkDate.XDataBind = ddlWorkDate.GetBPMBindingString(masterTable);//希望上班日
        hidWorkDateName.XDataBind = hidWorkDateName.GetBPMBindingString(masterTable);
        chkEducation.XDataBind = chkEducation.GetBPMBindingString(masterTable);
        ddlEducation.XDataBind = ddlEducation.GetBPMBindingString(masterTable);
        hidEducationName.XDataBind = hidEducationName.GetBPMBindingString(masterTable);
        ddlEducation.XDataBind = ddlEducation.GetBPMBindingString(masterTable);

        ddlMajorNo1.XDataBind = ddlMajorNo1.GetBPMBindingString(masterTable);//科系
        ddlMajorNo2.XDataBind = ddlMajorNo2.GetBPMBindingString(masterTable);
        ddlMajorNo3.XDataBind = ddlMajorNo3.GetBPMBindingString(masterTable);
        hidMajorName1.XDataBind = hidMajorName1.GetBPMBindingString(masterTable);
        hidMajorName2.XDataBind = hidMajorName2.GetBPMBindingString(masterTable);
        hidMajorName3.XDataBind = hidMajorName3.GetBPMBindingString(masterTable);
        ddlEnglishID.XDataBind = ddlEnglishID.GetBPMBindingString(masterTable);//英文
        hidEnglish.XDataBind = hidEnglish.GetBPMBindingString(masterTable);
        ddlJapaneseID.XDataBind = ddlJapaneseID.GetBPMBindingString(masterTable);
        hidJapanese.XDataBind = hidJapanese.GetBPMBindingString(masterTable);
        ddlOthers.XDataBind = ddlOthers.GetBPMBindingString(masterTable);
        txtCertificate.XDataBind = txtCertificate.GetBPMBindingString(masterTable);//證照需求
        txtComputeSkill.XDataBind = txtComputeSkill.GetBPMBindingString(masterTable);//電腦技能
        ddlComputeSelect.XDataBind = ddlComputeSelect.GetBPMBindingString(masterTable);
        rblItem3.XDataBind = rblItem3.GetBPMBindingString(masterTable);//是否接受身心障礙者
        chkDefectiveItem1.XDataBind = chkDefectiveItem1.GetBPMBindingString(masterTable);
        chkDefectiveItem2.XDataBind = chkDefectiveItem2.GetBPMBindingString(masterTable);
        chkDefectiveItem3.XDataBind = chkDefectiveItem3.GetBPMBindingString(masterTable);
        chkDefectiveItem4.XDataBind = chkDefectiveItem4.GetBPMBindingString(masterTable);
        chkDefectiveItem5.XDataBind = chkDefectiveItem5.GetBPMBindingString(masterTable);
        chkDefectiveItem6.XDataBind = chkDefectiveItem6.GetBPMBindingString(masterTable);
        //思維能力
        chkAttributeItem1.XDataBind = chkAttributeItem1.GetBPMBindingString(masterTable);
        chkAttributeItem2.XDataBind = chkAttributeItem2.GetBPMBindingString(masterTable);
        chkAttributeItem3.XDataBind = chkAttributeItem3.GetBPMBindingString(masterTable);
        chkAttributeItem4.XDataBind = chkAttributeItem4.GetBPMBindingString(masterTable);
        chkAttributeItem5.XDataBind = chkAttributeItem5.GetBPMBindingString(masterTable);
        chkAttributeItem6.XDataBind = chkAttributeItem6.GetBPMBindingString(masterTable);
        chkAttributeItem7.XDataBind = chkAttributeItem7.GetBPMBindingString(masterTable);
        chkAttributeItem8.XDataBind = chkAttributeItem8.GetBPMBindingString(masterTable);
        chkAttributeItem9.XDataBind = chkAttributeItem9.GetBPMBindingString(masterTable);
        chkAttributeItem10.XDataBind = chkAttributeItem10.GetBPMBindingString(masterTable);
        chkAttributeItem11.XDataBind = chkAttributeItem11.GetBPMBindingString(masterTable);

        chkAttributeItem12.XDataBind = chkAttributeItem12.GetBPMBindingString(masterTable);
        chkAttributeItem13.XDataBind = chkAttributeItem13.GetBPMBindingString(masterTable);
        chkAttributeItem14.XDataBind = chkAttributeItem14.GetBPMBindingString(masterTable);
        chkAttributeItem15.XDataBind = chkAttributeItem15.GetBPMBindingString(masterTable);
        chkAttributeItem16.XDataBind = chkAttributeItem16.GetBPMBindingString(masterTable);
        chkAttributeItem17.XDataBind = chkAttributeItem17.GetBPMBindingString(masterTable);
        chkAttributeItem18.XDataBind = chkAttributeItem18.GetBPMBindingString(masterTable);
        chkAttributeItem19.XDataBind = chkAttributeItem19.GetBPMBindingString(masterTable);
        chkAttributeItem20.XDataBind = chkAttributeItem20.GetBPMBindingString(masterTable);
        chkAttributeItem21.XDataBind = chkAttributeItem21.GetBPMBindingString(masterTable);
        chkAttributeItem22.XDataBind = chkAttributeItem22.GetBPMBindingString(masterTable);
        chkAttributeItem23.XDataBind = chkAttributeItem23.GetBPMBindingString(masterTable);

        atcDept.XDataBindText = atcDept.GetBPMBindingString(tableName: masterTable, colName: "DeptName");
        atcDept.XDataBindValue = atcDept.GetBPMBindingString(tableName: masterTable, colName: "DeptNo");

        txtExtDutyScript.XDataBind = txtExtDutyScript.GetBPMBindingString(masterTable);


        #endregion

        if (cocode == "T" || cocode == "Z")
        {
            ddlDutyNo.XDataBind = ddlDutyNo.GetBPMBindingString(masterTable);
            hidDutyScript.XDataBind = hidDutyScript.GetBPMBindingString(masterTable);
            hidDutyScript.HiddenExpress = string.Format("javascript('ddlDutyNoChange',{0})", ddlDutyNo.XDataBind);
            hidJobTypeName.HiddenExpress = string.Format("javascript('JobTypeChangeForTZ',{0})", ddlJobType.XDataBind);
            divAtcSelectCocode.Visible = false;
            divddlDutyNo.Visible = true;


        }
        else
        {
            //hidJobTypeName.HiddenExpress = string.Format("javascript('JobTypeChange',{0})", ddlJobType.XDataBind);
            hidJobTypeName.HiddenExpress = string.Format("javascript('NEWJobTypeChangeOnChange',{0})", ddlJobType.XDataBind);
            divAtcSelectCocode.Visible = true;
            divddlDutyNo.Visible = false;
            hidSupervisorExpYears.HiddenExpress = string.Format("javascript('chkSupervisorExpYearsValueChange',{0})", chkSupervisorExpYears.XDataBind);

        }


        rblItem1.HiddenExpress = string.Format("javascript('Item1IdChange',{0})", rblItem1.XDataBind);
        hidEmpTypeID.HiddenExpress = string.Format("javascript('EmpTypeIDChange',{0})", rblEmpType.XDataBind);
        rblItem2.HiddenExpress = string.Format("javascript('Item2Change',{0})", rblItem2.XDataBind);
        hidWorkDateName.HiddenExpress = string.Format("javascript('ddlWorkDateChange',{0})", ddlWorkDate.XDataBind);
        rblItem3.HiddenExpress = string.Format("javascript('Item3Change',{0})", rblItem3.XDataBind);
        //hidDutyScript.HiddenExpress = string.Format("javascript('Category1214',{0})", ddlDutyScriptId.XDataBind);
        hidEducationName.HiddenExpress = string.Format("javascript('EducationChange',{0})", chkEducation.XDataBind);
        hidEducationName.HiddenExpress = string.Format("javascript('ddlEducationChange',{0})", ddlEducation.XDataBind);
        hidMajorName1.HiddenExpress = string.Format("javascript('MajorName1Change',{0})", ddlMajorNo1.XDataBind);
        hidMajorName2.HiddenExpress = string.Format("javascript('MajorName2Change',{0})", ddlMajorNo2.XDataBind);
        hidMajorName3.HiddenExpress = string.Format("javascript('MajorName3Change',{0})", ddlMajorNo3.XDataBind);
        hidEnglish.HiddenExpress = string.Format("javascript('ddlEnglishIDChange',{0})", ddlEnglishID.XDataBind);
        hidJapanese.HiddenExpress = string.Format("javascript('ddlJapaneseIDChange',{0})", ddlJapaneseID.XDataBind);
        ddlComputeSelect.HiddenExpress = string.Format("javascript('ddlComputeSelectChange',{0})", ddlComputeSelect.XDataBind);

        Bind(srv);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM014Service srv)
    {

        atcDept.DataSource = srv.GetDeptData(LoginUser.CoCode);
        atcDept.DataBind();
        ddlMajorNo1.DataSource = srv.GetR1TYPE(LoginUser.CoCode);
        ddlMajorNo1.DataBind();
        ddlMajorNo2.DataSource = srv.GetR1TYPE(LoginUser.CoCode);
        ddlMajorNo2.DataBind();
        ddlMajorNo3.DataSource = srv.GetR1TYPE(LoginUser.CoCode);
        ddlMajorNo3.DataBind();
        ddlMajorNo1.Items.Insert(0, new ListItem("", ""));
        ddlMajorNo2.Items.Insert(0, new ListItem("", ""));
        ddlMajorNo3.Items.Insert(0, new ListItem("", ""));

        //string val = "A"; // 職務類別值可能是ABCD...
        if (LoginUser.CoCode == "T" || LoginUser.CoCode == "Z")
        {

            ddlDutyNo.DataSource = srv.GetR2TYPE(LoginUser.CoCode);
            ddlDutyNo.DataBind();
            ddlDutyNo.Items.Insert(0, new ListItem("", ""));
        }
        else {

            //電腦技能
            ddlComputeSelect.DataSource = srv.GetR3TYPE(LoginUser.CoCode);
            ddlComputeSelect.DataBind();
            ddlComputeSelect.Items.Insert(0, new ListItem("請選擇...", ""));

            //ddlDutyNo.DataSource = srv.GetUseJobTypeToDutytype(LoginUser.CoCode, "B");
            //ddlDutyNo.DataBind();


        }




    }



</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
        <title><%=PageLangs.Get("eform014_FormName", "新進員工僱用申請表")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform014.js?20250822002"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="C" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <br />

                    <div style="display:none">
                        <aspxform:XCheckBox ID="XCheckBox3" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox4" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox5" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox6" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox7" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox8" runat="server" />
                        </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">	
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm014_JobType", "職務類別")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            
                            <aspxform:XDropDownList ID="ddlJobType" runat="server">
                                <asp:ListItem Value="" Text=""></asp:ListItem>
                                <asp:ListItem Value="A" Text="A.管理類"></asp:ListItem>
                                <asp:ListItem Value="B" Text="B.業務類"></asp:ListItem>
                                <asp:ListItem Value="C" Text="C.工程/技術/資訊類"></asp:ListItem>
                                <asp:ListItem Value="D" Text="D.業務幕僚類"></asp:ListItem>
                                <asp:ListItem Value="E" Text="E.行政幕僚類"></asp:ListItem>

                                <asp:ListItem Value="01" Text="業務"></asp:ListItem>
                                <asp:ListItem Value="02" Text="行政幕僚"></asp:ListItem>
                                <asp:ListItem Value="03" Text="工程"></asp:ListItem>
                                <asp:ListItem Value="04" Text="儲訓人員"></asp:ListItem>
                                <asp:ListItem Value="05" Text="管理職"></asp:ListItem>
                                <asp:ListItem Value="06" Text="關係企業"></asp:ListItem>
                            </aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidJobTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <input type="hidden" id="hfAcSelectCocodeCacheName" runat="server" />
                        </div>
                     </div>
                     
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm014_Dept", "需求部門")%>
                            </div>
                            <div class="col-5 ContentB d-flex align-items-center">
                                <cc1:AutoComplete ID="atcDept" TextField="CombinedField" ValueField="deptno"
                                    runat="server" SearchField="deptno,deptabbv,leader,leadername">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="deptno" HorizontalAlign="Center" Width="120px" Title="部門編號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="deptabbv" HorizontalAlign="Center" Width="100px" Title="部門名稱" />

                                    </Columns>
                                </cc1:AutoComplete>
                                <aspxform:XTextBox ID="txtDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidGroupDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidGroupDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidLeader" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidLeaderName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder" id="div_ExtDutyScriptAcocode" style="display: none;">
                         <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm014_ExtDutyScript", "對外職務名稱	")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                            <aspxform:XTextBox ID="txtExtDutyScript" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                         </div>
                     </div>
                    <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm014_DutyScript", "內部職稱")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL" id="divddlDutyNo" runat="server">
                             <aspxform:XDropDownList ID="ddlDutyNo" runat="server" DataTextField="DUTYNAME" DataValueField="DUTYNO"></aspxform:XDropDownList>
                                  <aspxform:XTextBox ID="hidDutyScript" runat="server" HiddenInput="true" ></aspxform:XTextBox>
                         </div>
                        <div class="col-8" id="divAtcSelectCocode" runat="server">
                                            <uc3:UcAtcSelectEmp runat="server" ID="UcAtcSelectEmp" />
                                        </div>
                     </div>
                    <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm014_NeedQty", "需求人數")%>
                        </div>
                         <div class="col-10 ContentB">
                             <aspxform:XTextBox ID="txtNeedQty" BorderWidth="1" BorderColor="#DCDCDC" runat="server"></aspxform:XTextBox>
                                 <aspxform:XLabel ID="XLabel31" runat="server" Text="人"></aspxform:XLabel>        
                             <aspxform:XRadioButtonList ID="rblItem1" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="Item1_1" type="radio" name="Item1IdOptions" Text="新增職缺" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="Item1_2" type="radio" name="Item1IdOptions" Text="遞補離職同仁"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                             <aspxform:XTextBox ID="txtLeaveEmpName" BorderWidth="1" BorderColor="#DCDCDC" runat="server" CssClass="w-100"></aspxform:XTextBox>
                            <div Style="display: none">
                                   <aspxform:XTextBox ID="hidFormNeed" runat="server" HiddenInput="true" display="none"></aspxform:XTextBox>
            </div>
                         </div>
                     </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm014_JobAddress", "工作地點")%>                           
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtJobAddress" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                   
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm014_Age", "年齡")%>                          
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtAgeS" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>~
                            <aspxform:XTextBox ID="txtAgeE" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_EmpType", "人員性質")%>
                        </div>
                        <div class="col-4 ContentB BrText AlignL">
                                <div class="col-12 tr-box">
                                  <aspxform:XTextBox ID="hidEmpTypeID" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblEmpType" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblEmpType_1" type="radio" name="EmpTypeOptions" Text="正式" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblEmpType_2" type="radio" name="EmpTypeOptions" Text="約聘"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                </div>
                                <div class="col-12 tr-box AlignL">
                                    <aspxform:XDateTimePicker ID="dtpCT_SDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                    <aspxform:XLabel ID="lblDatesymbol" runat="server" Text="~"></aspxform:XLabel>
                            <aspxform:XDateTimePicker ID="dtpCT_EDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                  </div>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm014_Sex", "性別")%>                          
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlSex" runat="server">
                                <asp:ListItem Value="2" Text="不拘"></asp:ListItem>
                                <asp:ListItem Value="0" Text="男"></asp:ListItem>
                                <asp:ListItem Value="1" Text="女"></asp:ListItem>
                            </aspxform:XDropDownList>
                        </div>
                    </div>
                    <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_Item2", "相關工作經驗")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                             <div class="col-12 tr-box">
                             <aspxform:XRadioButtonList ID="rblItem2" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblItem2_1" type="radio" name="Item2IdOptions" Text="無經驗可" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblItem2_2" type="radio" name="Item2IdOptions" Text="需相關經驗"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                 <aspxform:XTextBox ID="txtExperience" BorderWidth="1" BorderColor="#DCDCDC" runat="server" ></aspxform:XTextBox>
                                 <aspxform:XLabel ID="XLabel1" runat="server" Text="年"></aspxform:XLabel> 
                             </div>
                               
                             <div class="col-12 tr-box AlignL" id="div_Experience" runat="server" style="display: none;">
                                 <aspxform:XLabel ID="XLabel9" runat="server" Text="相關工作經驗說明："></aspxform:XLabel>
                             <aspxform:XTextBox ID="txtExperienceNotes" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
    <aspxform:XCheckBox ID="chkSupervisorExpYears" runat="server" class="form-check-input" type="checkbox" checkedValue="1" />
    <aspxform:XTextBox ID="txtSeniority" BorderWidth=1 BorderColor=#DCDCDC runat=server></aspxform:XTextBox>
    <aspxform:XLabel ID="XLabel8" runat="server" Text="年"></aspxform:XLabel>   
                                 <aspxform:XTextBox ID="hidSupervisorExpYears" runat="server" HiddenInput="true"></aspxform:XTextBox>
                             </div>

                             
                         </div>
                     </div>
                    <div class="row TBborder" id="div_AbilityForTZ" style="display: none;">
                        <div class="col-2 Title bg-gray">        
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm014_Ability", "相關能力要求")%>
                        </div>
                        <div class="col-10 ContentB">
                           <aspxform:XTextBox ID="txtAbility" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm014_JobScript", "工作內容")%>
                        </div>
                        <div class="col-10 ContentB">
                           <aspxform:XTextBox ID="txtJobScript" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_OtherScript", "其他條件")%>
                        </div>
                        <div class="col-10 ContentB">
                           <aspxform:XTextBox ID="txtOtherScript" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_WorkDate", "希望上班日")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <div class="col-10 ContentA AlignL">
                                <aspxform:XTextBox ID="hidWorkDateName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XDropDownList ID="ddlWorkDate" runat="server">
                                <asp:ListItem Value="1" Text="不限"></asp:ListItem>
                                <asp:ListItem Value="2" Text="即時"></asp:ListItem>
                                <asp:ListItem Value="3" Text="兩周內"></asp:ListItem>
                                <asp:ListItem Value="4" Text="一個月內"></asp:ListItem>
                                <asp:ListItem Value="5" Text="可年後上班"></asp:ListItem>
                            </aspxform:XDropDownList>
                        </div>
                        </div>
                    </div>

                    </br>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_chkEducation", "教育程度")%>
                        </div>
                    <div class="col-10 ContentB BrText AlignL">
                        <aspxform:XTextBox ID="hidEducationName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XCheckBoxList ID="chkEducation" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Text="專科以下" Value="7" />
                                    <asp:ListItem Text="專科" Value="1" />
                                    <asp:ListItem Text="私立大學" Value="2" />
                                    <asp:ListItem Text="公立大學" Value="6" />
                                    <asp:ListItem Text="碩士" Value="3" />
                                    <asp:ListItem Text="博士" Value="4" />
                                </aspxform:XCheckBoxList>
                        <aspxform:XDropDownList ID="ddlEducation" runat="server" CssClass="w-100">
                                        <asp:ListItem Value="1" Text="研究所"></asp:ListItem>
                                        <asp:ListItem Value="2" Text="大學"></asp:ListItem>
                                        <asp:ListItem Value="3" Text="專科"></asp:ListItem>
                                        <asp:ListItem Value="4" Text="高中職"></asp:ListItem>
                                        <asp:ListItem Value="5" Text="不拘"></asp:ListItem>
                                  </aspxform:XDropDownList>
                    </div>
                    </div>



                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_MajorNo", "科系")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 ContentB">
                                <div class="col-4 ContentB">
                                    <aspxform:XLabel ID="XLabel4" runat="server" Text="順位一" Style="width: 300px"></aspxform:XLabel>
                                    </div>
                                <div class="col-4 ContentB">
                                    <aspxform:XLabel ID="XLabel2" runat="server" Text="順位二" Style="width: 300px"></aspxform:XLabel>
                                    </div>
                                <div class="col-4 ContentB">
                                     <aspxform:XLabel ID="XLabel3" runat="server" Text="順位三" Style="width: 300px"></aspxform:XLabel>
                                    </div>
                        </div>
                            <div class="col-12 ContentB ">
                                <div class="col-4 ContentB">
                                    <aspxform:XDropDownList ID="ddlMajorNo1" runat="server" DataTextField="MajorName" DataValueField="MajorNo"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidMajorName1" runat="server" HiddenInput="true" ></aspxform:XTextBox>
                                    </div>
                                <div class="col-4 ContentB">
                                    <aspxform:XDropDownList ID="ddlMajorNo2" runat="server" DataTextField="MajorName" DataValueField="MajorNo"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidMajorName2" runat="server" HiddenInput="true" ></aspxform:XTextBox>
                                    </div>
                                <div class="col-4 ContentB">
                                    <aspxform:XDropDownList ID="ddlMajorNo3" runat="server" DataTextField="MajorName" DataValueField="MajorNo"></aspxform:XDropDownList>
                        <aspxform:XTextBox ID="hidMajorName3" runat="server" HiddenInput="true" ></aspxform:XTextBox>
                                    </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_Langu", "語言能力")%>
                        </div>
                        <div class="col-10 ContentB">
                            <div class="col-4 ContentB ">
                                <aspxform:XLabel ID="XLabel5" runat="server" Text="英文"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidEnglish" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XDropDownList ID="ddlEnglishID" runat="server">
                                        <asp:ListItem Value="4" Text="不需要"></asp:ListItem>
                                        <asp:ListItem Value="1" Text="精通"></asp:ListItem>
                                        <asp:ListItem Value="2" Text="中等"></asp:ListItem>
                                        <asp:ListItem Value="3" Text="略懂"></asp:ListItem>                      
                                  </aspxform:XDropDownList>
                            </div>
                            <div class="col-4 ContentB ">
                                <aspxform:XLabel ID="XLabel6" runat="server" Text="日文"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidJapanese" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XDropDownList ID="ddlJapaneseID" runat="server">
                                        <asp:ListItem Value="4" Text="不需要"></asp:ListItem>
                                        <asp:ListItem Value="1" Text="精通"></asp:ListItem>
                                        <asp:ListItem Value="2" Text="中等"></asp:ListItem>
                                        <asp:ListItem Value="3" Text="略懂"></asp:ListItem>                      
                                  </aspxform:XDropDownList>
                                </div>
                            <div class="col-4 ContentB ">
                                <aspxform:XLabel ID="XLabel7" runat="server" Text="其他"></aspxform:XLabel>
                                <aspxform:XTextBox ID="ddlOthers" BorderWidth=1 BorderColor=#DCDCDC runat=server></aspxform:XTextBox>
                                </div>
                        </div>
                    </div>
                  

               <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_Certificate", "證照需求")%>
                        </div>
                        <div class="col-10 ContentB">
                           <aspxform:XTextBox ID="txtCertificate" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_ComputeSkill", "電腦技能")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 ContentB">
                                  <aspxform:XTextBox ID="txtComputeSkill" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                             </div>
                        <div class="col-12 ContentB">
                               <aspxform:XDropDownList ID="ddlComputeSelect" runat="server" DataTextField="ComputerSkill" DataValueField="ComputerSkill" ></aspxform:XDropDownList>
                            </div>
                        </div>

                    </div>
                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm014_CheckItemTitle3", "是否接受身心障礙者？")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 ContentB">
                                <aspxform:XRadioButtonList ID="rblItem3" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblItem3_1" name="MailTypeOptions" Text="是" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblItem3_2" name="MailTypeOptions" Text="否" ></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                </div>
                            <div class="col-12 ContentB">
                                <aspxform:XCheckBox ID="chkDefectiveItem1" runat="server" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkDefectiveItem2" runat="server" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkDefectiveItem3" runat="server" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkDefectiveItem4" runat="server" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkDefectiveItem5" runat="server" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkDefectiveItem6" runat="server" checkedValue="1" class="form-check-input" />
                            </div>
                        </div>
                    </div>

                    <div class="table-responsive" id="div_TraitsTZcocode" style="display: none;">
                        <h2 class="SubTitle"><%=PageLangs.Get("EForm014_AttributeTitle", "期望特質描述（依所需特質優先順位勾選3-5項）")%></h2>

                                            <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckAttributeItemA", "思維能力")%>
                        </div>
                    <div class="col-10 ContentB BrText AlignL">
                        <div class="col-12 tr-box AlignL">
                            <aspxform:XCheckBox ID="chkAttributeItem1" runat="server" class="form-check-input" type="checkbox" checkedValue="1" />
                            <aspxform:XCheckBox ID="chkAttributeItem2" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                            <aspxform:XCheckBox ID="chkAttributeItem3" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                            <aspxform:XCheckBox ID="chkAttributeItem4" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                            <aspxform:XCheckBox ID="chkAttributeItem5" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                            <aspxform:XCheckBox ID="chkAttributeItem6" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                            <aspxform:XCheckBox ID="chkAttributeItem7" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                        </div>
                    </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckAttributeItemB", "變局管理")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkAttributeItem8" runat="server" class="form-check-input" type="checkbox" checkedValue="1" />
                                <aspxform:XCheckBox ID="chkAttributeItem9" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem10" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckAttributeItemC", "工作管理")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkAttributeItem11" runat="server" class="form-check-input" type="checkbox" checkedValue="1" />
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckAttributeItemD", "工作態度")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkAttributeItem12" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem13" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem14" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem15" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem16" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem17" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckAttributeItemE", "人際互動")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkAttributeItem18" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem19" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem20" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckAttributeItemF", "調適能力")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkAttributeItem21" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem22" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem23" runat="server" type="checkbox" checkedValue="1" class="form-check-input" />
                            </div>
                        </div>
                    </div>
                        </div>



                    <br />

                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" IsShowUploader="true"/>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                    <uc3:uceFormComment ID="uceFormComment" runat="server" />
                    <br />


                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                    <uc3:uceFormApply ID="uceFormApply" runat="server" />
                </div>
            </section>
            <footer>
            </footer>

            <div>
                <input type="hidden" id="hfLoginUserCocode" runat="server">
                <input type="hidden" id="hfJsonFormData" runat="server">
                 <input type="hidden" id="hfBpStation" runat="server">
                <input type="hidden" id="hfFolio" runat="server">
                <input type="hidden" id="hfATCDutyScript" runat="server">
                
            </div>

            <div>
                <input type="hidden" id="hfTempDataDid" runat="server">
                <input type="hidden" id="hfTempData" runat="server">
                <input type="hidden" id="hfDataPid" runat="server">
                <input type="hidden" id="hfDataTid" runat="server">
                <input type="hidden" id="hfIsReject" runat="server">
            </div>

            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
            return DoTransaction(data)
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return DoTransaction(data)
		}
		
        TOPCO.FnsReady.push(function () {
            debugger;
		//表單載入後事件
        var bpStation = $("#hfBpStation").val();
        var LoginUserCocode = $("#hfLoginUserCocode").val();
            toggleJobTypeOptions(LoginUserCocode);
            if (LoginUserCocode == "T" || LoginUserCocode == "Z") {
                $("#div_TraitsTZcocode").show();
                $("#ddlComputeSelect").hide();
                $("#div_AbilityForTZ").show();
                $("#div_ExtDutyScriptAcocode").hide();
                
            }
            else
            {

                $("#ddlComputeSelect").show();
                $("#div_AbilityForTZ").hide();
                $("#div_ExtDutyScriptAcocode").show();
            }
            TOPCO.lockRejectForm();
        });
            validateMsg = {
                AttachFilesValue: '<%= PageLangs.Get("eform014_AttachFilesValue","請上傳附件") %>',
                ddlJobTypeValue: '<%= PageLangs.Get("eform014_JobTypeValue","職務類別必填") %>',
            atcDeptValue: '<%= PageLangs.Get("eform014_DeptValue","需求部門必填") %>',
            txtExtDutyScriptValue: '<%= PageLangs.Get("eform014_ExtDutyScriptValue","對外職務名稱必填") %>',
            ddlDutyNoValue: '<%= PageLangs.Get("eform014_DutyNoValue","內部職稱必填") %>',
                txtNeedQtyValue: '<%= PageLangs.Get("eform014_NeedQtyValue","需求人數必填") %>',
                txtNeedQtyTESTValue: '<%= PageLangs.Get("eform014_txtNeedQtyTESTValue","需求人數欄位有全形字元請轉換！") %>',
                txtAgeSTESTValue: '<%= PageLangs.Get("eform014_txtAgeSTESTValue","年齡欄位有全形字元請轉換！") %>',
            rblItem1IdValue: '<%= PageLangs.Get("eform014_Item1IdValue","請選擇新增職缺或遞補離職同仁") %>',
            txtJobAddressValue: '<%= PageLangs.Get("eform014_JobAddressValue","工作地點必填") %>',
            txtJobScriptValue: '<%= PageLangs.Get("eform014_JobScriptValue","工作內容必填") %>',
                rblItem3Value: '<%= PageLangs.Get("eform014_Item3Value","是否接受身心障礙者 必填") %>',
                chkDefectiveItemValue: '<%= PageLangs.Get("eform014_chkDefectiveItemValue","勾選接受身心障礙者請勾選項目") %>',
                EmpTypeDATEValue: '<%= PageLangs.Get("eform014_EmpTypeDATEValue","選擇約聘日期必填") %>',
                txtExperienceValue: '<%= PageLangs.Get("eform014_ExperienceValue","選擇需相關經驗年資必填") %>',
                txtExperienceNotesValue: '<%= PageLangs.Get("eform014_ExperienceNotesValue","選擇需相關經驗，工作經驗說明必填") %>',
            chkAttributeItemValue: '<%= PageLangs.Get("eform014_AttributeItemValue","期望特質描述必填") %>',
                txtAbilityValue: '<%= PageLangs.Get("eform014_AbilityValue","相關能力要求必填") %>',
                txtLeaveEmpNameValue: '<%= PageLangs.Get("eform014_LeaveEmpNameValue","選擇遞補離職同仁必填") %>',


        };
        </script>
    </form>
</body>
</html>

