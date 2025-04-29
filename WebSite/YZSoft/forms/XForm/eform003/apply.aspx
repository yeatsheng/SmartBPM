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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM003";
        var d1Table = "FRM003_D1";
        var srv = new FRM003Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_003", "個人教育訓練報告書");
        Title = formName;
        uceFormHeader.FormName = formName;
        var bpStation = GetBPstation();
        hidBpStation.Value = bpStation;
        // 多國語處理
        InitializeLang();

 //XLabel2.Visible = false;

        if (Request["did"] != null)//草稿
        {
            //rblAreaId.Enabled = false;//出差地區


        }


        if (Request["tid"] != null)//退件
        {
            atcAttachList.Enabled = false;

            rblArea.Enabled = false;
            txtClassTypeDesc.Style["width"] = "158px";
            div_addbtn.Style["display"] = "none";




        }

        #region BPM綁定主表資料欄位
        ddlCateID.XDataBind = ddlCateID.GetBPMBindingString(masterTable);
        hidCateName.XDataBind = hidCateName.GetBPMBindingString(masterTable);
        txtUnit.XDataBind = txtUnit.GetBPMBindingString(masterTable);
        hidAreaName.XDataBind = hidAreaName.GetBPMBindingString(masterTable);
        rblArea.XDataBind = rblArea.GetBPMBindingString(masterTable);
        hidClassType.XDataBind = hidClassType.GetBPMBindingString(masterTable);
        txtClassTypeDesc.XDataBind = txtClassTypeDesc.GetBPMBindingString(masterTable);
        txtClassTypeOtherDesc.XDataBind = txtClassTypeOtherDesc.GetBPMBindingString(masterTable);
        txtClassName.XDataBind = txtClassName.GetBPMBindingString(masterTable);
        rblClassCategory.XDataBind = rblClassCategory.GetBPMBindingString(masterTable);
        dtpSClassDate.XDataBind = dtpSClassDate.GetBPMBindingString(masterTable);
        dtpEClassDate.XDataBind = dtpEClassDate.GetBPMBindingString(masterTable);
        txtTeacher.XDataBind = txtTeacher.GetBPMBindingString(masterTable);
        txtClassTime.XDataBind = txtClassTime.GetBPMBindingString(masterTable);


        txtApplySubsidy.XDataBind = txtApplySubsidy.GetBPMBindingString(masterTable);
        //txtTempApplySubsidy.XDataBind = txtApplySubsidy.GetBPMBindingString(masterTable);
        txtTotalScore.XDataBind = txtTotalScore.GetBPMBindingString(masterTable);
        txtApprovedSubsidy.XDataBind = txtApprovedSubsidy.GetBPMBindingString(masterTable);
        //txtTempApprovedSubsidy.XDataBind = txtApprovedSubsidy.GetBPMBindingString(masterTable);
        txtAccumulatedSubsidy.XDataBind = txtAccumulatedSubsidy.GetBPMBindingString(masterTable);
        //txtTempAccumulatedSubsidy.XDataBind = txtAccumulatedSubsidy.GetBPMBindingString(masterTable);


        txtQuitScript.XDataBind = txtQuitScript.GetBPMBindingString(masterTable);
        txtCourseContent.XDataBind = txtCourseContent.GetBPMBindingString(masterTable);
        txtLearningExperience.XDataBind = txtLearningExperience.GetBPMBindingString(masterTable);
        txtWorkApplication.XDataBind = txtWorkApplication.GetBPMBindingString(masterTable);
        #endregion

        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);
        txtSubClassName.XDataBind = txtSubClassName.GetBPMBindingString(d1Table);
        txtSubClassTime.XDataBind = txtSubClassTime.GetBPMBindingString(d1Table);
        //lblSubClassName.XDataBind = lblSubClassName.GetBPMBindingString(d1Table);
        //lblSubClassTime.XDataBind = lblSubClassTime.GetBPMBindingString(d1Table);
        #endregion

        hidCateName.HiddenExpress = string.Format("javascript('CateIDValueChange',{0})", ddlCateID.XDataBind);
        hidAreaName.HiddenExpress = string.Format("javascript('AreaIdValueChange',{0})", rblArea.XDataBind);
        atcAttachList.XDataBindText = atcAttachList.GetBPMBindingString(tableName: masterTable, colName: "AttachList");
        atcAttachList.XDataBindValue = atcAttachList.GetBPMBindingString(tableName: masterTable, colName: "AttachList");
        atcAttachList.Columns.Add(new AutoCompleteColumn { BaseFieldName = "FormInstID", Title = PageLangs.Get("DocNo", "單號"), Width = 150 });
        atcAttachList.Columns.Add(new AutoCompleteColumn { BaseFieldName = "Folio", Title = PageLangs.Get("EForm_FormHistory_eFormInfo", "表單資訊"), Width = 250 });

        hidFormName.XDataBind = hidFormName.GetBPMBindingString(masterTable);
        hidFormUrl.XDataBind = hidFormUrl.GetBPMBindingString(masterTable);
        hidAttachFormUrl.XDataBind = hidAttachFormUrl.GetBPMBindingString(masterTable);
        linkAttach.HiddenExpress = string.Format("javascript('setAttachLink',{0})", hidAttachFormUrl.XDataBind);
        rblClassCategory.HiddenExpress = string.Format("javascript('ClassCategoryapprove',{0})", rblClassCategory.XDataBind);


        Bind(srv);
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
    private void Bind(FRM003Service srv)
    {
        atcAttachList.DataSource = srv.GetAttachForm002(LoginUser.UserID, LoginUser.CoCode);
        atcAttachList.DataBind();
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
     <script src="../../scripts/eForm/eform003.js?20250424003"></script>
<style>

.disabled {
    opacity: 0.5;
    pointer-events: none;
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
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR1" runat="server" DisplayStyle="A"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div class="row TBborder">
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
                                <aspxform:XTextBox ID="hidFormName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidAttachFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <div class="col-12 TableText">
                                    <span class="font-red"><%=PageLangs.Get("EForm003_detpmark", "(請附加”原教育訓練申請表”，若無申請，請立即補申請)")%></span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_Experience", "心得分類")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDropDownList ID="ddlCateID" runat="server" CssClass="w-25 dllH">
                                <asp:ListItem Value="000" Text="未分類"></asp:ListItem>
                                <asp:ListItem Value="378" Text="半導體"></asp:ListItem>
                                <asp:ListItem Value="379" Text="LCD"></asp:ListItem>
                                    <asp:ListItem Value="380" Text="LED"></asp:ListItem>
                                <asp:ListItem Value="384" Text="太陽能"></asp:ListItem>
                                <asp:ListItem Value="385" Text="環工"></asp:ListItem>
                            </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidCateName" runat="server" HiddenInput="true"></aspxform:XTextBox>

                       </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_ClassTypeDesc", "訓練類別")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="hidClassType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtClassTypeDesc" runat="server" ReadOnly="true"></aspxform:XTextBox>
                            <aspxform:XLabel ID="XLabel2" runat="server" style="display: none;">:</aspxform:XLabel>
                        <aspxform:XTextBox ID="txtClassTypeOtherDesc" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_ClassName", "課程名稱")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtClassName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" MaxLength="100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_ClassCategory", "課程類別")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XRadioButtonList ID="rblClassCategory" runat="server" RepeatDirection="Horizontal" >
                                <asp:ListItem Value="S" id="rblClassCategory_1" type="radio" name="ClassCategoryOptions" Text="單一課程"></asp:ListItem>
                                <asp:ListItem Value="M" id="rblClassCategory_2" type="radio" name="ClassCategoryOptions" Text="系列課程" ></asp:ListItem>
                            </aspxform:XRadioButtonList>

                        </div>
                    </div>

                    <div class="row TBborder" id ="div_addbtn" runat="server">
                        <div class="col-10 ContentB">
                            <div class="col-2 tr-box" id ="divAddedRevisions" >
                                <button class="btn btn-secondary text-start" runat="server" id="btnAdd"  type="button" onclick="addD1Row();"><%= PageLangs.Get("eform002_AddedRevisions","新增") %></button>
                            </div>
                                </div>
                     <div class="col-2 tr-box">
                            <div class="col-2 tr-box">
                            </div>
                            <div class="col-2 tr-box">
                                </div>
                            <div class="col-4 tr-box" >
                               
                                </div>
                          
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
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtSubClassName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtSubClassTime" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>

                                <td class="text-start" style="background-color:white">
                                    <button class="btn btn-secondary" type="button" onclick="delD1Row(this);" ><%=PageLangs.Get("Delete", "刪除") %></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                        </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm003_ClassDate", "上課日期")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDateTimePicker ID="dtpSClassDate" BorderWidth=1 BorderColor=#DCDCDC runat=server ></aspxform:XDateTimePicker>
                            <aspxform:XLabel ID="XLabel1" runat="server" Text="至"></aspxform:XLabel>
                            <aspxform:XDateTimePicker ID="dtpEClassDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_Teacher", "講師姓名")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtTeacher" runat="server" CssClass="w-50" BorderColor="#DCDCDC" BorderWidth="1" MaxLength="100"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_Area", "訓練地點")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="hidAreaName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblArea" runat="server" RepeatDirection="Horizontal" >
                                <asp:ListItem Value="1" id="rblArea_1" type="radio" name="AreaOptions" Text="國內"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblArea_2" type="radio" name="AreaOptions" Text="國外" ></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm003_Unit", "主辦單位")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtUnit" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm003_allTime", "實際總訓練時數")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtClassTime" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm003_ApplySubsidy", "實際申請費用")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtTempApplySubsidy" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtApplySubsidy" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>                        
                        </div>
                    </div>
                    
                    
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm003_TotalScore", "核定總學分數 ")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtTotalScore" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm003_ApprovedSubsidy", "核定補助金額")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtTempApprovedSubsidy" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ReadOnly="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="txtApprovedSubsidy" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>                        </div>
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
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm003_QuitScript", "離職扣款說明")%>
                            </div>
                            <div class="col-10 ContentB">
                              <aspxform:XTextBox ID="txtQuitScript" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6" ReadOnly="true"></aspxform:XTextBox>
                            </div>
                        </div>

                    <h2 class="SubTitle"><%=PageLangs.Get("EForm003_CourseContent", "訓練課程內容摘要 ：")%></h2>
                    <aspxform:XTextBox ID="txtCourseContent" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                    
                    <h2 class="SubTitle"><%=PageLangs.Get("EForm003_LearningExperience", "個人學習心得 ：")%></h2>
                    <aspxform:XTextBox ID="txtLearningExperience" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                    
                    <h2 class="SubTitle"><%=PageLangs.Get("EForm003_WorkApplication", "應用於工作之助益 ：")%></h2>
                    <aspxform:XTextBox ID="txtWorkApplication" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>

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

                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                
            </div>

            <div>
                
                <input type="hidden" id="hiddid" runat="server">
                <input type="hidden" id="Hidden7" runat="server">
                <input type="hidden" id="Hidden8" runat="server">
                <input type="hidden" id="Hidden9" runat="server">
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
            return applyDoTransaction(data);

        }

        TOPCO.FnBeforeSubmit = function (data) {
            debugger;
            //送件前事件
            return applyDoTransaction(data);
        }

        TOPCO.FnsReady.push(function () {
            debugger;
            
            //表單載入後事件
            document.querySelector('#txtClassTypeDesc .yz-xform-field-wrap').style.border = 'none';
            document.querySelector('#txtClassName .yz-xform-field-wrap').style.border = 'none';
            document.querySelector('#txtTempApprovedSubsidy .yz-xform-field-wrap').style.border = 'none';
            document.querySelector('#txtTempAccumulatedSubsidy .yz-xform-field-wrap').style.border = 'none';
            document.querySelector('#txtTotalScore .yz-xform-field-wrap').style.border = 'none';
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

            $('#rblClassCategory_1 input').prop('disabled', true);
            $('#rblClassCategory_2 input').prop('disabled', true);
            $('#rblArea_1 input').prop('disabled', true);
            $('#rblArea_2 input').prop('disabled', true);

        });
        valueText = {
            titleFolioText: '<%= PageLangs.Get("eform003_titleFolioText", "個人教育訓練報告書 ")%>',
        };
        validateMsg = {
            AttachListValue: '<%= PageLangs.Get("eform003_AttachLis","請附原教育訓練申請表") %>',
            UnitValue: "<%= PageLangs.Get("eform003_UnitValue","主辦單位為必填！") %>",
            ClassTimeValue: "<%= PageLangs.Get("eform003_NoUnit","實際總訓練時數為必填！") %>",
            ApplySubsidyValue: "<%= PageLangs.Get("eform003_ApplySubsidyValue","實際申請費用為必填！") %>",
            QuitScriptValue: "<%= PageLangs.Get("eform003_QuitScriptValue","離職扣款說明為必填！") %>",
            CourseContentValue: "<%= PageLangs.Get("eform003_CourseContentValue","訓練課程內容摘要為必填！") %>",
            LearningExperienceValue: "<%= PageLangs.Get("eform003_LearningExperienceValue","個人學習心得必填！") %>",
            WorkApplicationValue: "<%= PageLangs.Get("eform003_WorkApplicationValue","應用於工作之助益為必填！") %>",
            DateLateValue: "<%= PageLangs.Get("eform002_DateLate","上課開始日期不可晚於結束日期！") %>",
            applySubsidyhigValue: "<%= PageLangs.Get("eform003_applySubsidyhigValue","「實際申請費用」不可超過(不含)「核定補助金額」！") %>",

            SubClassNameyValue: "<%= PageLangs.Get("eform003_SubClassNameyValue","上課開始日期不可晚於結束日期！") %>",
            NoClassTimeValue: "<%= PageLangs.Get("eform002_NoClassTime","系列課程名稱為必填！") %>",
            txtSubClassTimeValue: "<%= PageLangs.Get("eform003_txtSubClassTimeValue","時數為必填！") %>",
            frm106d1rowNULL: '<%= PageLangs.Get("EForm106_frm106d1rowNULL","請新增明細") %>',
            confirm5: '<%= PageLangs.Get("EForm106_confirm5","「實際總訓練時數與系列課程加總時數不同，是否確定送出？") %>',


                NoClassTimeNumberValue: "<%= PageLangs.Get("eform002_NoClassTimeNumber","上課時數為必填！") %>",
                NoClassAmtValue: "<%= PageLangs.Get("eform002_NoClassAmt","訓練費用為必填！") %>",
                NoApplySubsidyValue: "<%= PageLangs.Get("eform002_NoApplySubsidy","申請補助金額為必填！") %>",
                NoLearningGoalsValue: "<%= PageLangs.Get("eform002_NoLearningGoals","受訓之學習目的為必填！") %>",
                alerttODAYValue: '<%= PageLangs.Get("EForm002_alerttODAYValue","所選日期必須在今天之後！") %>',

        };

    </script>
</body>
</html>
