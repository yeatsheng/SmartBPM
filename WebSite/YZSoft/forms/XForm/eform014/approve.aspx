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
        var masterTable = "FRM014";
        var srv = new FRM014Service(_dbSrv);
        var formName = PageLangs.Get("eform014_FormName", "新進員工僱用申請表");
        Title = formName;
        uceFormHeader.FormName = formName;
        var bpStation = GetBPstation();

        hfBpStation.Value = bpStation;
        var formData = GetFormData<Form014Data>();
        var cocode = formData.FRM014.CoCode;
        hfcocode.Value = cocode;

        var ODEmpNo = formData.FRM014.ODEmpNo;
        hfODEmpNo.Value = ODEmpNo;

        var loginuserEmpmo = LoginUser.UserID;
        hfloginuserEmpmo.Value = loginuserEmpmo;
        //hfLoginUserCocode.Value = cocode;
        if (cocode == "T" || cocode == "Z")
        {
            chkEducation.Visible = false;
            ddlEducation.Visible = true;
        }
        else {
            chkEducation.Visible = true;
            ddlEducation.Visible = false;
        }

        // 多國語處理
        //InitializeLang();
        #region lbl欄位多國語
        XLabel10.Text = PageLangs.Get("EForm014_YearQty", "單位年度提報之預算人數");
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

        //if (bpStation == "B") { 
        //    div_ATCEmpno.Visible = true;
        //}
        //if (bpStation == "C") { 
        //    div_h2.Visible = true;
        //}

        if (formData != null)
        {

        }

        #region BPM綁定主表資料欄位
        //hidODEmpNo.XDataBind = hidODEmpNo.GetBPMBindingString(masterTable);
        txtJobCode.XDataBind = txtJobCode.GetBPMBindingString(masterTable);
        txtYearQty.XDataBind = txtYearQty.GetBPMBindingString(masterTable);
        hidJobType.XDataBind = hidJobType.GetBPMBindingString(masterTable);
        lblJobTypeName.XDataBind = lblJobTypeName.GetBPMBindingString(masterTable);
        //ddlJobType.XDataBind = ddlJobType.GetBPMBindingString(masterTable);
        txtNeedQty.XDataBind = txtNeedQty.GetBPMBindingString(masterTable);//需求人數
        txtLeaveEmpName.XDataBind = txtLeaveEmpName.GetBPMBindingString(masterTable);//遞補離職同仁
        rblItem1.XDataBind = rblItem1.GetBPMBindingString(masterTable);
        lblJobAddress.XDataBind = lblJobAddress.GetBPMBindingString(masterTable);//工作地點
        lblAgeS.XDataBind = lblAgeS.GetBPMBindingString(masterTable);
        lblAgeE.XDataBind = lblAgeE.GetBPMBindingString(masterTable);
        rblEmpType.XDataBind = rblEmpType.GetBPMBindingString(masterTable);//正式、約聘
        hidEmpTypeID.XDataBind = hidEmpTypeID.GetBPMBindingString(masterTable);
        rblItem2.XDataBind = rblItem2.GetBPMBindingString(masterTable);
        dtpCT_SDate.XDataBind = dtpCT_SDate.GetBPMBindingString(masterTable);
        dtpCT_EDate.XDataBind = dtpCT_EDate.GetBPMBindingString(masterTable);
        hidCT_SDate.XDataBind = hidCT_SDate.GetBPMBindingString(masterTable);
        hidCT_EDate.XDataBind = hidCT_EDate.GetBPMBindingString(masterTable);
        lblSex.XDataBind = lblSex.GetBPMBindingString(masterTable);
        txtExperience.XDataBind = txtExperience.GetBPMBindingString(masterTable);
        /*uctExperienceNotes.XDataBind = uctExperienceNotes.GetBPMBindingString(masterTable);*///相關工作經驗說明
        txtExperienceNotes.XDataBind = txtExperienceNotes.GetBPMBindingString(masterTable);
        chkSupervisorExpYears.XDataBind = chkSupervisorExpYears.GetBPMBindingString(masterTable);
        txtSeniority.XDataBind = txtSeniority.GetBPMBindingString(masterTable);//帶人經驗年資

        txtAbility.XDataBind = txtAbility.GetBPMBindingString(masterTable);
        uctJobScript.XDataBind = uctJobScript.GetBPMBindingString(masterTable);//工作內容

        uctOtherScript.XDataBind = uctOtherScript.GetBPMBindingString(masterTable);//其他條件
        lblWorkDateName.XDataBind = lblWorkDateName.GetBPMBindingString(masterTable);//希望上班日     
        chkEducation.XDataBind = chkEducation.GetBPMBindingString(masterTable);
        ddlEducation.XDataBind = ddlEducation.GetBPMBindingString(masterTable);
        hidEducationName.XDataBind = hidEducationName.GetBPMBindingString(masterTable);//教育程度Education/EducationName
        lblMajorName1.XDataBind = lblMajorName1.GetBPMBindingString(masterTable);
        lblMajorName2.XDataBind = lblMajorName2.GetBPMBindingString(masterTable);
        lblMajorName3.XDataBind = lblMajorName3.GetBPMBindingString(masterTable);
        hidMajorNo1.XDataBind = hidMajorNo1.GetBPMBindingString(masterTable);
        hidMajorNo2.XDataBind = hidMajorNo2.GetBPMBindingString(masterTable);
        hidMajorNo3.XDataBind = hidMajorNo3.GetBPMBindingString(masterTable);
        lblEnglish.XDataBind = lblEnglish.GetBPMBindingString(masterTable);//英文
        hidEnglishID.XDataBind = hidEnglishID.GetBPMBindingString(masterTable);//英文
        lblJapanese.XDataBind = lblJapanese.GetBPMBindingString(masterTable);
        hidJapaneseID.XDataBind = hidJapaneseID.GetBPMBindingString(masterTable);
        lblOthers.XDataBind = lblOthers.GetBPMBindingString(masterTable);
        uctCertificate.XDataBind = uctCertificate.GetBPMBindingString(masterTable);//證照需求
        uctComputeSkill.XDataBind = uctComputeSkill.GetBPMBindingString(masterTable);//電腦技能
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

        lblDeptName.XDataBind = lblDeptName.GetBPMBindingString(masterTable);
        hidDeptNo.XDataBind = hidDeptNo.GetBPMBindingString(masterTable);
        lblExtDutyScript.XDataBind = lblExtDutyScript.GetBPMBindingString(masterTable);
        lblDutyScript.XDataBind = lblDutyScript.GetBPMBindingString(masterTable);
        hidDutyNo.XDataBind = hidDutyNo.GetBPMBindingString(masterTable);

        atcOD.XDataBindText = atcOD.GetBPMBindingString(tableName: masterTable, colName: "ODEmpName");
        atcOD.XDataBindValue = atcOD.GetBPMBindingString(tableName: masterTable, colName: "ODEmpNo");
        atcOD.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號")});
        atcOD.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });
        lblODExtNo.XDataBind = lblODExtNo.GetBPMBindingString(masterTable);

        #endregion
        rblItem1.HiddenExpress = string.Format("javascript('Item1IdChange',{0})", rblItem1.XDataBind);
        hidEmpTypeID.HiddenExpress = string.Format("javascript('EmpTypeIDChange',{0})", rblEmpType.XDataBind);
        rblItem2.HiddenExpress = string.Format("javascript('Item2Change',{0})", rblItem2.XDataBind);
        //rblItem3.HiddenExpress = string.Format("javascript('Item3Change',{0})", rblItem3.XDataBind);
        lblSex.HiddenExpress = string.Format("javascript('lblSexChange',{0})", lblSex.XDataBind);

        if (bpStation == "C" || bpStation == "B" || bpStation == "FINISH")
        {
            var extnoVal = srv.GetExtNo(formData.FRM014.ODEmpNo, formData.APP_EFORM_COMMON.Cocode);
            //hidODExtNo.Text = extnoVal;
            hfODExtNo.Value = extnoVal;
            lblODExtNo.Value = extnoVal;
        }
        if (bpStation.Equals("D") || bpStation.Equals("A") || bpStation.Equals("E")) {
            uceFormApply.HasUnderstand = true;
        }

        //公司階層主管E中集團董事長的前一個簽核者關卡且申請人的直屬主管不為集董時，顯示上呈按鈕
        if (FormSetting.IsShowReportTo && bpStation.Equals("E") && LoginUser.UserID.Equals(srv.ReportToPreSigner(formData, LoginUser)) && srv.CheckSupervisorGC(formData, LoginUser))
        {
            uceFormApply.HasReportTo = true;
            hidIsReportToChairman.Value = "NO"; //送件的狀態判斷，送件略過集董
        }

        Bind(srv);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM014Service srv)
    {
        //var yzReq = new YZRequest(context);
        //var formData = yzReq.GetFromPostData<Form014Data>();

        var formData = GetFormData<Form014Data>();
        var ApplyEmpNo = formData.APP_EFORM_COMMON.ApplyEmpNo;
        //hfFolio.Value = FolioVal;
        atcOD.DataSource = srv.GetOD(formData.FRM014.CoCode, formData.APP_EFORM_COMMON.ApplyEmpNo);
        atcOD.DataBind();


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
    <script src="../../scripts/eForm/eform014.js?20250822001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="C" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <br />

                    <div style="display:none">
                        <aspxform:XCheckBox ID="XCheckBox3" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox4" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox5" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox6" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox7" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox8" runat="server" />
                        </div>

                    <div class="SubTitle" id="div_h2" style="display: none; vertical-align: bottom; padding-left: 25px;">
                        <aspxform:XLabel ID="XLabel10" runat="server" Text="單位年度提報之預算人數" ></aspxform:XLabel>
                    <aspxform:XTextBox ID="txtYearQty" runat="server" BorderColor="#DCDCDC" Style="width: 50px; height: 25px; border-width: 1px; text-align: left;" BorderWidth="1"></aspxform:XTextBox>

                        </div>
                        
                    
                   
                    <div class="row TBborder" id="div_ATCEmpno" style="display: none;">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                      <%=PageLangs.Get("EForm012_OD", "招募人員")%> 
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <cc1:AutoComplete ID="atcOD" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec">                              
                            </cc1:AutoComplete>
                        </div>
                  <aspxform:XLabel ID="lblODExtNo" runat="server" style="display: none;"></aspxform:XLabel>

               
                        <div class="col-2 Title bg-gray">	

                     
                        </div>
                        <div class="col-4 ContentA AlignL">

                        </div>
                    </div>
                    <div class="row TBborder" id="div_JobCode" style="display: none;">
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm014_JobCode", "職務代碼")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <%--<aspxform:XLabel ID="lblJobCode" runat="server" Text=""></aspxform:XLabel>--%>
                            <aspxform:XTextBox ID="txtJobCode" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                     </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">	
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm014_JobType", "職務類別")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XLabel ID="lblJobTypeName" runat="server" Text=""></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidJobType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                     </div>
                     
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm014_Dept", "需求部門")%>
                            </div>
                            <div class="col-5 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblDeptName" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>

                                <aspxform:XTextBox ID="txtDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidGroupDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidGroupDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidLeader" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidLeaderName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm014_ExtDutyScript", "對外職務名稱	")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                             <aspxform:XLabel ID="lblExtDutyScript" runat="server"></aspxform:XLabel>
                         </div>
                     </div>
                    <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm014_DutyScript", "內部職稱")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                             <aspxform:XLabel ID="lblDutyScript" runat="server"></aspxform:XLabel>
                         </div>
                        <aspxform:XTextBox ID="hidDutyNo" runat="server" HiddenInput="true" ></aspxform:XTextBox>
                     </div>
                    <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm014_NeedQty", "需求人數")%>
                        </div>
                         <div class="col-10 ContentB">
                             <aspxform:XTextBox ID="txtNeedQty" BorderWidth="1" BorderColor="#DCDCDC" runat="server" Enabled="false"></aspxform:XTextBox>
                                 <aspxform:XLabel ID="XLabel31" runat="server" Text="人"></aspxform:XLabel>        
                             <aspxform:XRadioButtonList ID="rblItem1" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                    <asp:ListItem Value="1" id="Item1_1" type="radio" name="Item1IdOptions" Text="新增職缺" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="Item1_2" type="radio" name="Item1IdOptions" Text="遞補離職同仁"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                             <aspxform:XTextBox ID="txtLeaveEmpName" BorderWidth="1" BorderColor="#DCDCDC" runat="server" Enabled="false" CssClass="w-100"></aspxform:XTextBox>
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
                            <aspxform:XLabel ID="lblJobAddress" runat="server"></aspxform:XLabel>
                        </div>
                   
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm014_Age", "年齡")%>                          
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblAgeS" runat="server"></aspxform:XLabel>~
                            <aspxform:XLabel ID="lblAgeE" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_EmpType", "人員性質")%>
                        </div>
                        <div class="col-4 ContentB BrText AlignL">
                                <div class="col-12 tr-box">
                                  <aspxform:XTextBox ID="hidEmpTypeID" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblEmpType" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                    <asp:ListItem Value="1" id="rblEmpType_1" type="radio" name="EmpTypeOptions" Text="正式" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblEmpType_2" type="radio" name="EmpTypeOptions" Text="約聘"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                </div>
                                <div class="col-12 tr-box AlignL">
                                    <aspxform:XDateTimePicker ID="dtpCT_SDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"/>
                                    <aspxform:XLabel ID="lblDatesymbol" runat="server" Text="~"></aspxform:XLabel>
                            <aspxform:XDateTimePicker ID="dtpCT_EDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"/>
                                  
                                <aspxform:XTextBox ID="hidCT_SDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="hidCT_EDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <span class="TableText font-red">*</span>
                            <%=PageLangs.Get("EForm014_Sex", "性別")%>                          
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblSex" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_Item2", "相關工作經驗")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                             <div class="col-12 tr-box">
                             <aspxform:XRadioButtonList ID="rblItem2" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                    <asp:ListItem Value="1" id="rblItem2_1" type="radio" name="Item2IdOptions" Text="無經驗可" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblItem2_2" type="radio" name="Item2IdOptions" Text="需相關經驗"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                 <%--<aspxform:XLabel ID="lblExperience" runat="server"></aspxform:XLabel>--%>

                            <aspxform:XLabel ID="txtExperience" runat="server" ></aspxform:XLabel>
                                 <aspxform:XLabel ID="XLabel1" runat="server" Text="年"></aspxform:XLabel>   
                             </div>
                             <div class="col-12 tr-box AlignL" id="div_Experience" runat="server" style="display: none;">
                                 <aspxform:XLabel ID="XLabel9" runat="server" Text="相關工作經驗說明："></aspxform:XLabel>
      
                             <aspxform:XTextBox ID="txtExperienceNotes" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>
    <aspxform:XCheckBox ID="chkSupervisorExpYears" runat="server" class="form-check-input" type="checkbox" checkedValue="1" Enabled="false"/>
    <aspxform:XTextBox ID="txtSeniority" BorderWidth=1 BorderColor=#DCDCDC runat=server Enabled="false"></aspxform:XTextBox>
    <aspxform:XLabel ID="XLabel8" runat="server" Text="年"></aspxform:XLabel>   
                             </div>
                         </div>
                     </div>
                    <div class="row TBborder" id="div_AbilityForTZ" style="display: none;">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_Ability", "相關能力要求")%>
                        </div>
                        <div class="col-10 ContentB">
                           <aspxform:XTextBox ID="txtAbility" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">    
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm014_JobScript", "工作內容")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctJobScript" runat="server" /> 
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_OtherScript", "其他條件")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctOtherScript" runat="server" /> 
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_WorkDate", "希望上班日")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <div class="col-10 ContentA AlignL">
                                <aspxform:XLabel ID="lblWorkDateName" runat="server"></aspxform:XLabel>
                        </div>
                        </div>
                    </div>

                    </br>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_chkEducation", "教育程度")%>
                        </div>
                    <div class="col-10 ContentB BrText AlignL">
                        <div class="col-10 ContentB BrText AlignL">
                        <aspxform:XTextBox ID="hidEducationName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XCheckBoxList ID="chkEducation" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                    <asp:ListItem Text="專科以下" Value="7" />
                                    <asp:ListItem Text="專科" Value="1" />
                                    <asp:ListItem Text="私立大學" Value="2" />
                                    <asp:ListItem Text="公立大學" Value="6" />
                                    <asp:ListItem Text="碩士" Value="3" />
                                    <asp:ListItem Text="博士" Value="4" />
                                </aspxform:XCheckBoxList>
                            <aspxform:XDropDownList ID="ddlEducation" runat="server" CssClass="w-100" Enabled="false">
                                        <asp:ListItem Value="1" Text="研究所"></asp:ListItem>
                                        <asp:ListItem Value="2" Text="大學"></asp:ListItem>
                                        <asp:ListItem Value="3" Text="專科"></asp:ListItem>
                                        <asp:ListItem Value="4" Text="高中職"></asp:ListItem>
                                        <asp:ListItem Value="5" Text="不拘"></asp:ListItem>
                                  </aspxform:XDropDownList>
                    </div>
                    </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_MajorNo", "科系")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 ContentB">
                                <aspxform:XLabel ID="XLabel4" runat="server" Text="順位一" Style="width: 300px"></aspxform:XLabel>
                                <aspxform:XLabel ID="XLabel2" runat="server" Text="順位二" Style="width: 300px"></aspxform:XLabel>
                                <aspxform:XLabel ID="XLabel3" runat="server" Text="順位三" Style="width: 300px"></aspxform:XLabel>

                        </div>
                            <div class="col-12 ContentB ">
                                <aspxform:XLabel ID="lblMajorName1" runat="server" Style="width: 300px"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblMajorName2" runat="server" Style="width: 300px"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblMajorName3" runat="server" Style="width: 300px"></aspxform:XLabel>
                            </div>
                            <aspxform:XTextBox ID="hidMajorNo1" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidMajorNo2" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidMajorNo3" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_Langu", "語言能力")%>
                        </div>
                        <div class="col-10 ContentB">
                            <div class="col-4 ContentB ">
                                <aspxform:XLabel ID="XLabel5" runat="server" Text="英文"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblEnglish" runat="server" ></aspxform:XLabel>
                            </div>
                            <aspxform:XTextBox ID="hidEnglishID" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <div class="col-4 ContentB ">
                                <aspxform:XLabel ID="XLabel6" runat="server" Text="日文"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblJapanese" runat="server" ></aspxform:XLabel>
                                </div>
                            <aspxform:XTextBox ID="hidJapaneseID" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <div class="col-4 ContentB ">
                                <aspxform:XLabel ID="XLabel7" runat="server" Text="其他"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblOthers" runat="server" ></aspxform:XLabel>
                                </div>
                        </div>
                    </div>
                  

               <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_Certificate", "證照需求")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctCertificate" runat="server" /> 
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm014_ComputeSkill", "電腦技能")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctComputeSkill" runat="server" /> 
                        </div>
                    </div>
                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm014_CheckItemTitle3", "是否接受身心障礙者？")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 ContentB">
                                <aspxform:XRadioButtonList ID="rblItem3" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                    <asp:ListItem Value="1" id="rblItem3_1" name="MailTypeOptions" Text="是" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblItem3_2" name="MailTypeOptions" Text="否" ></asp:ListItem>
                                </aspxform:XRadioButtonList>
                                </div>
                            <div class="col-12 ContentB">
                                <aspxform:XCheckBox ID="chkDefectiveItem1" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                                <aspxform:XCheckBox ID="chkDefectiveItem2" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                                <aspxform:XCheckBox ID="chkDefectiveItem3" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                                <aspxform:XCheckBox ID="chkDefectiveItem4" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                                <aspxform:XCheckBox ID="chkDefectiveItem5" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
                                <aspxform:XCheckBox ID="chkDefectiveItem6" runat="server" checkedValue="1" class="form-check-input" Enabled="false"/>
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
                            <aspxform:XCheckBox ID="chkAttributeItem1" runat="server" Enabled="false" class="form-check-input" type="checkbox" checkedValue="1" />
                            <aspxform:XCheckBox ID="chkAttributeItem2" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                            <aspxform:XCheckBox ID="chkAttributeItem3" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                            <aspxform:XCheckBox ID="chkAttributeItem4" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                            <aspxform:XCheckBox ID="chkAttributeItem5" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                            <aspxform:XCheckBox ID="chkAttributeItem6" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                            <aspxform:XCheckBox ID="chkAttributeItem7" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                        </div>
                    </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckAttributeItemB", "變局管理")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkAttributeItem8" runat="server" Enabled="false" class="form-check-input" type="checkbox" checkedValue="1" />
                                <aspxform:XCheckBox ID="chkAttributeItem9" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem10" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckAttributeItemC", "工作管理")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkAttributeItem11" runat="server" Enabled="false" class="form-check-input" type="checkbox" checkedValue="1" />
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckAttributeItemD", "工作態度")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkAttributeItem12" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem13" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem14" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem15" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem16" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem17" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckAttributeItemE", "人際互動")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkAttributeItem18" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem19" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem20" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm014_CheckAttributeItemF", "調適能力")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkAttributeItem21" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem22" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                                <aspxform:XCheckBox ID="chkAttributeItem23" runat="server" Enabled="false" type="checkbox" checkedValue="1" class="form-check-input" />
                            </div>
                        </div>
                    </div>
                        </div>



                    <br />

                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"/>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true" />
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
                <input type="hidden" id="hfcocode" runat="server">
                <input type="hidden" id="hfODEmpNo" runat="server">
                <input type="hidden" id="hfloginuserEmpmo" runat="server">
                <input type="hidden" id="hfJsonFormData" runat="server">
                 <input type="hidden" id="hfBpStation" runat="server">
                <input type="hidden" id="hfFolio" runat="server">
                <input type="hidden" id="hfODExtNo" runat="server">
                <input type="hidden" id="hidIsReportToChairman" runat="server" />

                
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
		};

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return DoTransaction(data)
		};
		
        TOPCO.FnsReady.push(function () {
            //表單載入後事件
            var cocode = $("#hfcocode").val();
            var bpStation = $("#hfBpStation").val();
            var loginuserEmpmo = $("#hfloginuserEmpmo").val();
            var ODEmpNo = $("#hfODEmpNo").val();
            

            if (cocode == "T" || cocode == "Z") {
                $("#div_TraitsTZcocode").show();
                $("#div_AbilityForTZ").show();
            }
            else {
                $("#div_TraitsTZcocode").hide();
                $("#div_AbilityForTZ").hide();
                if (bpStation == "B") {
                    $("#div_ATCEmpno").show();

                }
            }

            if (bpStation == "C") {

                $("#div_h2").show();
    
            }
            debugger;
            //職務代碼顯示 if (bpStation == "C" || bpStation == "E" || bpStation == "B" || bpStation == "FINISH")
            if (bpStation == "FINISH" || bpStation == "B" || (loginuserEmpmo == ODEmpNo)) {
                $("#div_JobCode").show();
                
            }
              
        });



            TOPCO.FnAfterPost = function (data) {
            //送件提交後事件   
            debugger;
            //APIHandle(TOPCO.tempData);
            //try {
            //    // 1) 先做 API 驗證，失敗就回傳 false，也不丟例外
            //    if (!APIHandle(TOPCO.tempData)) {
            //        return false;  // 表單卡住，但不會進到 BPM 底層 catch
            //    }

            //    // 2) 如果需要 FINISH/B 的後續，就再呼叫
            //    var step = agent.StepName.split('-')[0];
            //    if (step === 'FINISH' || step === 'B') {
            //        return FinishHandle(TOPCO.tempData);
            //    }

            //    return true;
            //}
            //catch (e) {
            //    // 如果 APIHandle 或其它程式還不小心 throw
            //    // 你可以在這裡再 alert(e.message)，然後 return false
            //    alert(e.message);
            //    return false;
            //}



		
            if (data.success === false) return false;
            ////測試api
            //if (agent.StepName.split('-')[0] === 'A') {

            //    return APIHandle(TOPCO.tempData);
            //}

            if (agent.StepName.split('-')[0] === 'FINISH') { //FINISH
                //sendHR(data);
                //return APIHandle(TOPCO.tempData);
                return FinishHandle(TOPCO.tempData);
            }
            if (agent.StepName.split('-')[0] === 'B') {
                //sendHR(data);
                return FinishHandle(TOPCO.tempData);
            }

        };


		TOPCO.FnAfterRecedeApply = function (data) {
			//退件給申請人事件  
		};	
		TOPCO.FnAfterRecedeOther = function (data) {
			//退件給非申請人事件
        };

            validateMsg = {
                ddlJobTypeValue: '<%= PageLangs.Get("eform014_JobTypeValue","職務類別必填") %>',
                atcDeptValue: '<%= PageLangs.Get("eform014_DeptValue","需求部門必填") %>',
                txtExtDutyScriptValue: '<%= PageLangs.Get("eform014_ExtDutyScriptValue","對外職務名稱必填") %>',
                ddlDutyNoValue: '<%= PageLangs.Get("eform014_DutyNoValue","內部職稱必填") %>',
                txtNeedQtyValue: '<%= PageLangs.Get("eform014_NeedQtyValue","需求人數必填") %>',
                rblItem1IdValue: '<%= PageLangs.Get("eform014_Item1IdValue"," 請選擇新增職缺或遞補離職同仁") %>',
                txtJobAddressValue: '<%= PageLangs.Get("eform014_JobAddressValue","工作地點必填") %>',
                txtJobScriptValue: '<%= PageLangs.Get("eform014_JobScriptValue","工作內容必填") %>',
                rblItem3Value: '<%= PageLangs.Get("eform014_Item3Value","是否接受身心障礙者 必填") %>',
                chkAttributeItemValue: '<%= PageLangs.Get("eform014_AttributeItemValue","期望特質描述必填") %>',
                atcODValue: '<%= PageLangs.Get("eform014_ODValue","招募人員必填") %>',
                txtYearQtyValue: '<%= PageLangs.Get("eform014_YearQtyValue","單位年度提報之預算人數必填") %>',
                txtYearQtyTESTValue: '<%= PageLangs.Get("eform014_txtYearQtyTESTValue","單位年度提報之預算人數欄位有全形字元請轉換！") %>',
};
        </script>
    </form>
</body>
</html>
