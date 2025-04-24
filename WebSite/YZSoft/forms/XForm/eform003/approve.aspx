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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM003";
        var d1Table = "FRM003_D1";
        var srv = new FRM003Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_003", "個人教育訓練報告書");
        Title = formName;
        uceFormHeader.FormName = formName;
        // 多國語處理
        InitializeLang();
        var bpStation = GetBPstation();
        hidBpStation.Value = GetBPstation();
        chkReport3.Text = PageLangs.Get("EForm012_ckReport3", "此篇心得願意公開給同仁觀看");

        #region BPM綁定主表資料欄位

        hidAttachList.XDataBind = hidAttachList.GetBPMBindingString(masterTable);
        chkReport3.XDataBind = chkReport3.GetBPMBindingString(masterTable);
        //uctCateName.XDataBind = uctCateName.GetBPMBindingString(masterTable);
        lblCateName.XDataBind = lblCateName.GetBPMBindingString(masterTable);
        hidAreaName.XDataBind = hidAreaName.GetBPMBindingString(masterTable);
        rblArea.XDataBind = rblArea.GetBPMBindingString(masterTable);
        lblClassTypeDesc.XDataBind = lblClassTypeDesc.GetBPMBindingString(masterTable);
        lblClassTypeOtherDesc.XDataBind = lblClassTypeOtherDesc.GetBPMBindingString(masterTable);
        hidClassType.XDataBind = hidClassType.GetBPMBindingString(masterTable);
        uctClassName.XDataBind = uctClassName.GetBPMBindingString(masterTable);


        rblClassCategory.XDataBind = rblClassCategory.GetBPMBindingString(masterTable);
        //dtpSClassDate.XDataBind = dtpSClassDate.GetBPMBindingString(masterTable);
        //dtpEClassDate.XDataBind = dtpEClassDate.GetBPMBindingString(masterTable);
        hidSClassDate.XDataBind = hidSClassDate.GetBPMBindingString(masterTable);
        hidEClassDate.XDataBind = hidEClassDate.GetBPMBindingString(masterTable);

        lblTeacher.XDataBind = lblTeacher.GetBPMBindingString(masterTable);
        uctUnit.XDataBind = uctUnit.GetBPMBindingString(masterTable);
        txtClassTime.XDataBind = txtClassTime.GetBPMBindingString(masterTable);

        txtApplySubsidy.XDataBind = txtApplySubsidy.GetBPMBindingString(masterTable);
        //txtTempApplySubsidy.XDataBind = txtApplySubsidy.GetBPMBindingString(masterTable);
        txtTotalScore.XDataBind = txtTotalScore.GetBPMBindingString(masterTable);
        txtApprovedSubsidy.XDataBind = txtApprovedSubsidy.GetBPMBindingString(masterTable);
        //txtTempApprovedSubsidy.XDataBind = txtApprovedSubsidy.GetBPMBindingString(masterTable);
        txtAccumulatedSubsidy.XDataBind = txtAccumulatedSubsidy.GetBPMBindingString(masterTable);
        //txtTempAccumulatedSubsidy.XDataBind = txtAccumulatedSubsidy.GetBPMBindingString(masterTable);

        txtQuitScript.XDataBind = txtQuitScript.GetBPMBindingString(masterTable);
        //txtCourseContent.XDataBind = txtCourseContent.GetBPMBindingString(masterTable);
        //txtLearningExperience.XDataBind = txtLearningExperience.GetBPMBindingString(masterTable);
        //txtWorkApplication.XDataBind = txtWorkApplication.GetBPMBindingString(masterTable);
        uctCourseContent.XDataBind = uctCourseContent.GetBPMBindingString(masterTable);
        uctLearningExperience.XDataBind = uctLearningExperience.GetBPMBindingString(masterTable);
        uctWorkApplication.XDataBind = uctWorkApplication.GetBPMBindingString(masterTable);

        #endregion


        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);
        lblSubClassName.XDataBind = lblSubClassName.GetBPMBindingString(d1Table);
        lblSubClassTime.XDataBind = lblSubClassTime.GetBPMBindingString(d1Table);
        #endregion

        hidEClassDate.HiddenExpress = string.Format("javascript('genBuisnessTripDate',{0})", hidEClassDate.XDataBind);
        rblClassCategory.HiddenExpress = string.Format("javascript('ClassCategoryapprove',{0})", rblClassCategory.XDataBind);

        var formData = GetFormData<Form003Data>();
        var FormUrl = formData.FRM003.FormUrl;
        //var AttachList = formData.FRM003.AttachList;
        var FormName = formData.FRM003.FormName;

        if (string.IsNullOrEmpty(FormUrl))
        {
            XHyperLink1.Visible = false;
        }
        else
        {
            XHyperLink1.NavigateUrl = ResolveUrl(FormUrl);
            XHyperLink1.Text = FormName;
            XHyperLink1.Visible = true;
        }

        var ClassTypeVal = formData.FRM003.ClassType;

        // 預設先隱藏欄位
        lblClassTypeOtherDesc.Visible = false;
        XLabel1.Visible = false;
        // 如果 ClassTypeVal 為 "5"，顯示欄位
        if (ClassTypeVal == "5")
        {
            lblClassTypeOtherDesc.Visible = true;
            XLabel1.Visible = true;


        }
        else {
            lblClassTypeOtherDesc.Visible = false;

        }


    }
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        foreach (ListItem listItem in rblArea.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm001_AreaId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in rblClassCategory.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm003_ClassCategory_{0}", listItem.Value), listItem.Text);
        }
    }


</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("EFormName_003", "個人教育訓練報告書")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713003">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624003"></script>
    <script src="../../scripts/eForm/eform003.js?20250424001"></script>


</head>
    
<body>

    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="A" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <br />
                    <%--<div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm003_attach", "教育訓練申請表")%>
                        </div>
                        <div class="col-10">
                            <div class="row ContentB">  
                                <div class="col-12">
                                    <aspxform:XTextBox ID="hidAttachList" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <cc1:AutoComplete ID="atcAttachList" runat="server" ValueField="FormInstID" TextField="Folio" SearchField="FormInstID,Folio" OnClientSelectedValueChanged="atcAttachListOnChange"></cc1:AutoComplete>
                        <aspxform:XHyperLink ID="linkAttach" runat="server" Visible="false" Target="_blank"></aspxform:XHyperLink>
                                </div>
                                <aspxform:XTextBox ID="hidFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidAttachFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <div class="col-12 TableText">
                                    <span class="font-red"><%=PageLangs.Get("EForm003_detpmark", "(請附加”原教育訓練申請表”，若無申請，請立即補申請")%></span>
                                </div>
                            </div>
                        </div>
                    </div>--%>


                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm001_attachApprove", "個人教育訓練申請表")%>
                        </div>
                        <div class="col-10">
                            <div class="row ContentB">  
                                <aspxform:XTextBox ID="hidAttachList" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XHyperLink ID="XHyperLink1" runat="server" Target="_blank"  CssClass="left-align-link"></aspxform:XHyperLink>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_Experience", "心得分類")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblCateName" runat="server"></aspxform:XLabel>
                            <aspxform:XCheckBox ID="chkReport3" runat="server" checkedValue="1" Checked="true" style="color: red" class="form-check-input" />

                       </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_ClassTypeDesc", "訓練類別")%>
                        </div>
                        <div class="col-10 ContentB">
            
                            <aspxform:XLabel ID="lblClassTypeDesc" runat="server"></aspxform:XLabel>
        <aspxform:XLabel ID="XLabel1" runat="server">:</aspxform:XLabel>
                            <aspxform:XLabel ID="lblClassTypeOtherDesc" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidClassType" runat="server" HiddenInput="true"></aspxform:XTextBox>
<%--                            <aspxform:XTextBox ID="txtClhidClassTypeassTypeDesc" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" MaxLength="100" ReadOnly="true"></aspxform:XTextBox>--%>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_ClassName", "課程名稱")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctClassName" runat="server" />
<%--                            <aspxform:XTextBox ID="txtClassName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" MaxLength="100" ReadOnly="true"></aspxform:XTextBox>--%>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_ClassCategory", "課程類別")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XRadioButtonList ID="rblClassCategory" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                <asp:ListItem Value="S" id="rblClassCategory_1" type="radio" name="ClassCategoryOptions" Text="單一課程"></asp:ListItem>
                                <asp:ListItem Value="M" id="rblClassCategory_2" type="radio" name="ClassCategoryOptions" Text="系列課程" ></asp:ListItem>
                            </aspxform:XRadioButtonList>

                        </div>
                    </div>
                    <div class="row TBborder" id ="div_delbtn">
                        <table class="table table-bordered" id="tableD1"  runat="server">
                        <thead class="table-secondary" >
                            <tr>
                                <th class="tg-0pky table-warning" style="padding:10px"><%= PageLangs.Get("eform02_DocSeq","序號") %></th>
    
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform003_SubClassName","系列課程名稱") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform003_ClassTime","時數") %></th>
                                
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="xgdDocSeq" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblSubClassName" runat="server" /></td> 
                                <td class="tg-0pky"><aspxform:XLabel ID="lblSubClassTime" runat="server"></aspxform:XLabel></td> 
                                
                    
                            </tr>
                        </tbody>
                    </table>
                        </div>


                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_ClassDate", "上課日期")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="hidSClassDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidEClassDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_Teacher", "講師姓名")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblTeacher" runat="server"></aspxform:XLabel>
<%--                            <aspxform:XTextBox ID="txtTeacher" runat="server" CssClass="w-50" BorderColor="#DCDCDC" BorderWidth="1" MaxLength="100" ReadOnly="true"></aspxform:XTextBox>--%>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_Area", "訓練地點")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="hidAreaName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblArea" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                <asp:ListItem Value="1" id="rblArea_1" type="radio" name="AreaOptions" Text="國內"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblArea_2" type="radio" name="AreaOptions" Text="國外" ></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_Unit", "主辦單位")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <uc3:ucHtmlText ID="uctUnit" runat="server" />
<%--                            <aspxform:XTextBox ID="txtUnit" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>--%>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_allTime", "實際總訓練時數")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtClassTime" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_ApplySubsidy", "實際申請費用")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtTempApplySubsidy" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ReadOnly="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtApplySubsidy" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_TotalScore", "核定總學分數 ")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtTotalScore" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_ApprovedSubsidy", "核定補助金額")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtTempApprovedSubsidy" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ReadOnly="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtApprovedSubsidy" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                       
                        </div>
                        <div class="col-4 ContentA AlignL">

                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_AccumulatedSubsidy", "累計補助金額")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtTempAccumulatedSubsidy" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ReadOnly="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="txtAccumulatedSubsidy" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm003_QuitScript", "離職扣款說明")%>
                            </div>
                            <div class="col-10 ContentB">
                              <aspxform:XTextBox ID="txtQuitScript" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
                            </div>
                        </div>

                    <h2 class="SubTitle"><%=PageLangs.Get("EForm003_CourseContent", "訓練課程內容摘要 ：")%></h2>
                    <uc3:ucHtmlText ID="uctCourseContent" runat="server" />
<%--                    <aspxform:XTextBox ID="txtCourseContent" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>--%>
                    
                    <h2 class="SubTitle"><%=PageLangs.Get("EForm003_LearningExperience", "個人學習心得 ：")%></h2>
                    <uc3:ucHtmlText ID="uctLearningExperience" runat="server" />
<%--                    <aspxform:XTextBox ID="txtLearningExperience" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>--%>
                    
                    <h2 class="SubTitle"><%=PageLangs.Get("EForm003_WorkApplication", " 應用於工作之助益 ：")%></h2>
                    <uc3:ucHtmlText ID="uctWorkApplication" runat="server" />
<%--                    <aspxform:XTextBox ID="txtWorkApplication" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>--%>

                    <div class="not007">
                        <h2 class="SubTitle" style="color: #831E16"><%=PageLangs.Get("EForm003_caption", "附註：")%>
                        </h2>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm003_caption_1", "‧請點選課程名稱，由系統自動帶出課程資訊。")%>
                        </p>

                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm003_caption_2", "‧學分數由人資主管核定，依現行教育訓練程序書之規定：")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            &nbsp;<%=PageLangs.Get("EForm003_caption_21", "(1) 每滿三小時認列一學分，未滿三小時者，依比例認列。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            &nbsp;<%=PageLangs.Get("EForm003_caption_22", "(2) 單項課程與系列課程至多認列六學分。")%>
                        </p>

                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm003_caption_3", "‧專案培訓、長期進修同仁及國外受訓同仁應於報告書附加證照之電子檔。")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm003_caption_4", "‧報告書填寫規範如下:")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            &nbsp;<%=PageLangs.Get("EForm003_caption_41", "(1) 補助金額1,000元以下或訓練時數6小時以內者，應繳交500~1,000字心得報告。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            &nbsp;<%=PageLangs.Get("EForm003_caption_42", "(2) 補助金額1,000~3,000元或訓練時數介於6至16小時內者，應繳交1,000~2,000字心得報告。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            &nbsp;<%=PageLangs.Get("EForm003_caption_43", "(3) 補助金額3,000元以上或訓練時數16小時以上者，應繳交2,000字心得報告。")%>
                        </p>
                    </div>


                    <div class="mt-4">
                        <!-- 各表單內容 -->
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
            </div>

            <div>
                <input type="hidden" id="Hidden1" runat="server">
                <input type="hidden" id="hidIsShowApproveType" runat="server" />
                <input type="hidden" id="hidCocode" runat="server">
  
                <input type="hidden" id="hidIsReportToChairman" runat="server" />
                <input type="hidden" id="hidGroupChairman" runat="server">
            </div>
            <div>
            </div>
        </div>
        <uc3:loading ID="Loading" runat="server"></uc3:loading>

    </form>
    <script type="text/javascript">
        TOPCO.FnBeforeDraft = function (data) {
            debugger;
            //暫存前事件
            return approveDoTransaction(data);
        }

        TOPCO.FnBeforeSubmit = function (data) {
            debugger;
            //送件前事件
            return approveDoTransaction(data);
        }

        TOPCO.FnsReady.push(function () {
            debugger;
            //表單載入後事件
            //delEmptyD1();
            var bpStation = $("#hidBpStation").val();

            //核定總學分數，教育訓練承辦(A)和教育訓練主管(C)關卡：開放填寫，必填
            if (bpStation === 'A' || bpStation === 'C') {
                //$('#txtApprovedSubsidy input').attr('disabled', false);//啟用
                $('#txtApprovedSubsidy input').attr('disabled', false).css({
                    'border-color': 'Gainsboro',
                    'border-width': '1px',
                    'border-style': 'solid',
                    'height': '30px'

                }); 
            }
            //(此篇心得願意公開給同仁觀看)預設為勾選且唯讀。階層主管(B)、教育訓練承辦(A)或教育訓練主管(C)關卡：開放填寫
            if (bpStation === 'B' || bpStation === 'A' || bpStation === 'C') {

                $('#ext-24').prop('disabled', false);//啟用
                $('#ext-24').prop('checked', true);   // 自動勾選（可選）
            }
            else {
                $('#ext-24').prop('disabled', true);//禁用
            }

            //離職扣款說明=>非教育訓練承辦(FINISH)關卡：Label，需支援換行
            if (bpStation !== 'FINISH') {
                $('#txtQuitScript textarea').attr('disabled', true);//禁用

                //$('#txtQuitScript textarea').attr('disabled', false).css({
                //    'border-color': 'Gainsboro',
                //    'border-width': '1px',
                //    'border-style': 'solid',
                //    'height': '30px'

                //}); 

            } else {
                
                
                
            }
            //核定總學分數TotalScore教育訓練承辦(A)和教育訓練主管(C)關卡：開放填寫，必填
            if (bpStation === 'A' || bpStation === 'C') {

                document.querySelector('#txtTotalScore .yz-xform-field-wrap').style.border = 'block';//啟用

            }
            else {
                //document.querySelector('#txtTotalScore .yz-xform-field-wrap').style.border = 'none';
                let field = document.querySelector('#txtTotalScore .yz-xform-field-wrap');
                if (field) {
                    field.style.border = 'none'; // 移除邊框
                }

                let input = document.querySelector('#txtTotalScore textarea, #txtTotalScore input');
                if (input) {
                    input.style.border = "none";
                    input.style.backgroundColor = "transparent";
                    input.style.resize = "none";
                    input.style.outline = "none";
                    input.style.pointerEvents = "none";  // 讓欄位完全不可點擊
                    input.setAttribute("readonly", "true"); // 確保 readonly 屬性
                }

            }

            //改uct
            //document.querySelector('#txtClassTypeDesc .yz-xform-field-wrap').style.border = 'none';
            //document.querySelector('#txtClassName .yz-xform-field-wrap').style.border = 'none';
            document.querySelector('#txtTempApprovedSubsidy .yz-xform-field-wrap').style.border = 'none';
            document.querySelector('#txtTempAccumulatedSubsidy .yz-xform-field-wrap').style.border = 'none';
            //document.querySelector('#txtTotalScore .yz-xform-field-wrap').style.border = 'none';

            document.querySelector('#txtTempApplySubsidy .yz-xform-field-wrap').style.border = 'none';
            document.querySelector('#txtClassTime .yz-xform-field-wrap').style.border = 'none'; //實際總訓練時數
            //隱藏但保持可存取性
            $('#<%= txtApplySubsidy.ClientID %>').css('visibility', 'hidden');
            $('#<%= txtApprovedSubsidy.ClientID %>').css('visibility', 'hidden');
            $('#<%= txtAccumulatedSubsidy.ClientID %>').css('visibility', 'hidden');

            var ApplySubsidy = $('#<%= txtApplySubsidy.ClientID %> input').val(); 
            var ApprovedSubsidy = $('#<%= txtApprovedSubsidy.ClientID %> input').val(); 
            var AccumulatedSubsidy = $('#<%= txtAccumulatedSubsidy.ClientID %> input').val();


            var formatApplySubsidy = formatToThousands(ApplySubsidy);
            $('#txtTempApplySubsidy input').val(formatApplySubsidy); //實際申請費用
            var formatApprovedSubsidy = formatToThousands(ApprovedSubsidy);
            $('#txtTempApprovedSubsidy input').val(formatApprovedSubsidy); //核定補助金額
            var formatAccumulatedSubsidy = formatToThousands(AccumulatedSubsidy);
            $('#txtTempAccumulatedSubsidy input').val(formatAccumulatedSubsidy); //累計補助金額

            //監聽多個輸入框
            let $inputs = $("#txtTempApplySubsidy input, #txtTempApprovedSubsidy input, #txtTempAccumulatedSubsidy input");

            $inputs.on("input", function () {
                formatNumberInput($(this));
            });

            $inputs.on("keypress", function (event) {
                restrictInputToNumbers(event);
            });

        });

        TOPCO.FnAfterPost = function (data) {
            //送件提交後事件
            debugger;
            var cocodeVal = $("#hidCocode").val();
            var bpStation = $("#hidBpStation").val();
            /*return FinishHandle(TOPCO.tempData);*/

            if (bpStation === 'FINISH') {
                return FinishHandle(TOPCO.tempData);

            }
            if (agent.StepName.split('-')[0] === 'FINISH') { //FINISH歸檔資料寫入Edureport

                //return FinishHandle(TOPCO.tempData);
            }


        };
        TOPCO.FnAfterRecedeApply = function (data) {
            //退件給申請人事件  
        };
        TOPCO.FnAfterRecedeOther = function (data) {
            //退件給非申請人事件
        };


        valueText = {
            titleFolioText: '<%= PageLangs.Get("eform003_titleFolioText", "個人教育訓練報告書 ")%>',
        };
        validateMsg = {
            TotalScoreValue: "<%= PageLangs.Get("eform003_TotalScoreValue","核定總學分數為必填！") %>",

            NoClassNameValue: "<%= PageLangs.Get("eform002_NoClassName","課程名稱為必填！") %>",
                NoUnitValue: "<%= PageLangs.Get("eform002_NoUnit","授課單位為必填！") %>",
                NoAreaValue: "<%= PageLangs.Get("eform002_NoArea","受訓地點為必填！") %>",
                NoClassCategoryValue: "<%= PageLangs.Get("eform002_ClassCategory","課程類別為必填！") %>",
                NoClassDateValue: "<%= PageLangs.Get("eform002_NoClassDate","上課日期為必填！") %>",
                DateLateValue: "<%= PageLangs.Get("eform003_DateLate","上課開始日期不可晚於結束日期！") %>",
                TimeLateValue: "<%= PageLangs.Get("eform002_TimeLate","上課開始時間不可晚於結束時間！") %>",
                NoClassTimeValue: "<%= PageLangs.Get("eform002_NoClassTime","上課總時數為必填！") %>",
                NoClassTimeNumberValue: "<%= PageLangs.Get("eform002_NoClassTimeNumber","上課時數為必填！") %>",
                NoClassAmtValue: "<%= PageLangs.Get("eform002_NoClassAmt","訓練費用為必填！") %>",
                NoApplySubsidyValue: "<%= PageLangs.Get("eform002_NoApplySubsidy","申請補助金額為必填！") %>",
                NoLearningGoalsValue: "<%= PageLangs.Get("eform002_NoLearningGoals","受訓之學習目的為必填！") %>",
                alerttODAYValue: '<%= PageLangs.Get("EForm002_alerttODAYValue","所選日期必須在今天之後！") %>',

        };



    </script>
</body>
</html>
