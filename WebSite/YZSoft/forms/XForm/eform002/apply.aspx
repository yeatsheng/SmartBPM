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
    protected string HRAssist3 = ""; // 預設值
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM002";
        var d1Table = "FRM002_D1";
        var srv = new FRM002Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform002_FormName", "個人教育訓練申請表");
        lblTo.Text= lblTo2.Text= PageLangs.Get("eform002_To", "至");
        //txtYearSubsidy.Text = LoginUser.UserName;

        var txtCreditsEarnedVal = srv.GetCreditsEarned(LoginUser.CoCode,DateTime.Now.Year,LoginUser.UserID);
        txtCreditsEarned.Text = txtCreditsEarnedVal;

        HRAssist3 = srv.HR_Assist3(LoginUser.CoCode);

        if (!string.IsNullOrEmpty(did)) {//暫存
            hfTempDataDid.Value = did;
        }

        if (!string.IsNullOrEmpty(tid))//退件
        {
            hfDataTid.Value = tid;
            if (!string.IsNullOrEmpty(pid))
            {
                hfDataPid.Value = pid;
            }
            hidBpStation.Value = GetBPstation();
        }


        txtClassName.XDataBind = txtClassName.GetBPMBindingString(masterTable);
        txtUnit.XDataBind = txtUnit.GetBPMBindingString(masterTable);
        hidAreaName.XDataBind = hidAreaName.GetBPMBindingString(masterTable);
        rblArea.XDataBind = rblArea.GetBPMBindingString(masterTable);
        rblClassCategory.XDataBind = rblClassCategory.GetBPMBindingString(masterTable);
        dtpSClassDate.XDataBind = dtpSClassDate.GetBPMBindingString(masterTable);
        dtpEClassDate.XDataBind = dtpEClassDate.GetBPMBindingString(masterTable);
        hidSClassTime.XDataBind = hidSClassTime.GetBPMBindingString(masterTable);
        hidEClassTime.XDataBind = hidEClassTime.GetBPMBindingString(masterTable);
        txtClassLocation.XDataBind = txtClassLocation.GetBPMBindingString(masterTable);
        txtExitTime.XDataBind = txtExitTime.GetBPMBindingString(masterTable);
        txtClassTime.XDataBind = txtClassTime.GetBPMBindingString(masterTable);
        txtClassAmt.XDataBind = txtClassAmt.GetBPMBindingString(masterTable);

        txtYearSubsidy.XDataBind = txtYearSubsidy.GetBPMBindingString(masterTable);
        txtApplySubsidy.XDataBind = txtApplySubsidy.GetBPMBindingString(masterTable);

        txtApprovedSubsidy.XDataBind = txtApprovedSubsidy.GetBPMBindingString(masterTable);
        //hidApprovedSubsidy.XDataBind = hidApprovedSubsidy.GetBPMBindingString(masterTable);
        txtAccumulatedSubsidy.XDataBind = txtAccumulatedSubsidy.GetBPMBindingString(masterTable);
        //hidAccumulatedSubsidy.XDataBind = hidAccumulatedSubsidy.GetBPMBindingString(masterTable);
        hidClassTypeDesc.XDataBind = hidClassTypeDesc.GetBPMBindingString(masterTable);
        rblClassType.XDataBind = rblClassType.GetBPMBindingString(masterTable);
        txtCreditsEarned.XDataBind = txtCreditsEarned.GetBPMBindingString(masterTable);
        txtLearningGoals.XDataBind = txtLearningGoals.GetBPMBindingString(masterTable);
        txtQuitScript.XDataBind = txtQuitScript.GetBPMBindingString(masterTable);
        //txtClassTime.XDataBind = txtClassTime.GetBPMBindingString(masterTable);

        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);
        txtSubClassName.XDataBind = txtSubClassName.GetBPMBindingString(d1Table);
        txtSubClassTime.XDataBind = txtSubClassTime.GetBPMBindingString(d1Table);
        #endregion

        if (Request["did"] != null)
        {//草稿
            //txtTempClassAmt.XDataBind = txtClassAmt.GetBPMBindingString(masterTable);
            //txtTempApplySubsidy.XDataBind = txtApplySubsidy.GetBPMBindingString(masterTable);
        }
        else {

        }
        hidClassTypeDesc.HiddenExpress = string.Format("javascript('ClassTypeDescValue',{0})", rblClassType.XDataBind);
        rblClassCategory.HiddenExpress = string.Format("javascript('ClassCategoryLoad',{0})", rblClassCategory.XDataBind);
        //rblClassCategory.Express = string.Format("javascript('ClassCategoryChange',{0})", rblClassCategory.XDataBind);
        hidAreaName.HiddenExpress = string.Format("javascript('AreaNameValueChange',{0})", rblArea.XDataBind);

        txt2STimeH.Items.Add(new ListItem("",""));
        txt2ETimeH.Items.Add(new ListItem("",""));
        txt2STimeM.Items.Add(new ListItem("",""));
        txt2ETimeM.Items.Add(new ListItem("",""));
        for(int i = 0; i < 24; i++)
        {
            txt2STimeH.Items.Add(new ListItem(i.ToString("00"),i.ToString()));
            txt2ETimeH.Items.Add(new ListItem(i.ToString("00"),i.ToString()));
        }
        for(int i = 0; i < 12; i++)
        {
            txt2STimeM.Items.Add(new ListItem((i*5).ToString("00"),(i*5).ToString()));
            txt2ETimeM.Items.Add(new ListItem((i*5).ToString("00"),(i*5).ToString()));
        }
        //UserBind(srv);
        Bind(srv);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM002Service srv) {
        string treaClass = LoginUser.Dclass.PadLeft(2, '0');
        txtYearSubsidy.Text = srv.GetYearSubsidy(LoginUser.CoCode, treaClass);
        txtYearSubsidy.DataBind();
        txtTemp1.Text = txtYearSubsidy.Text;
        txtYearSubsidy.Visible = false;


        int currentYear = DateTime.Now.Year; // 取得當前年份
        var year =  currentYear.ToString(); // 設定 Label 顯示年份

        txtAccumulatedSubsidy.Text= srv.GetAccumulatedSubsidy(LoginUser.CoCode,year,LoginUser.UserID);
        txtAccumulatedSubsidy.DataBind();
        txtTemp2.Text = txtAccumulatedSubsidy.Text;
        txtAccumulatedSubsidy.Visible = false;

        //txtCreditsEarned.Text= srv.GetCreditsEarned(LoginUser.CoCode,year,LoginUser.UserID);
        //txtCreditsEarned.DataBind();
    }

    /// <summary>
    /// 受訓學員名單資料繫結
    /// </summary>
    private void UserBind(FRM002Service srv)
    {
        //atcUserTemp.DataSource = srv.GetUser();
        //atcUserTemp.DataBind();


    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220700201">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/Numeral.js"></script>
    <script src="../../scripts/eForm/eform002.js?20250528009"></script>
    <style>
    .w-10 {
            width: 11.6% !important;
          }
</style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="A"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm002_lblClassNameTitle", "課程名稱")%>
                          
                        </div>
                        <div class="col-10 ContentA AlignL">
                          <aspxform:XTextBox ID="txtClassName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span> 
                           <%=PageLangs.Get("EForm002_UnitTitlee", "主辦單位")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XTextBox ID="txtUnit" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>

                     <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                           <%=PageLangs.Get("EForm002_AreaTitle", "受訓地點")%>
                        </div>
                        <div class="col-4 ContentB align-items-center">
                            <aspxform:XTextBox ID="hidAreaName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblArea" runat="server" RepeatDirection="Horizontal" >
                                <asp:ListItem Value="1" id="rblArea_1" type="radio" name="AreaOptions" Text="國內" Selected="True" ></asp:ListItem>
                                <asp:ListItem Value="2" id="rblArea_2" type="radio" name="AreaOptions" Text="國外" ></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm002_ClassCategor", "課程類別")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XRadioButtonList ID="rblClassCategory" runat="server" RepeatDirection="Horizontal" >
                                <asp:ListItem Value="S" id="rblClassCategory_1" type="radio" name="ClassCategoryOptions" Text="單一課程" Selected="True" ></asp:ListItem>
                                <asp:ListItem Value="M" id="rblClassCategory_2" type="radio" name="ClassCategoryOptions" Text="系列課程" ></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                       
                    </div>

                    <div class="row TBborder" id ="div_addbtn">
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
    
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform002_ToAddress","系列課程名稱") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform002_Remark","時數") %></th>
                                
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
                           <%=PageLangs.Get("EForm002_lblClassDate", "上課日期")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                             <aspxform:XDateTimePicker ID="dtpSClassDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                              <aspxform:XLabel ID="lblTo" runat="server"></aspxform:XLabel>
                             <aspxform:XDateTimePicker ID="dtpEClassDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                          
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                           <%=PageLangs.Get("EForm002_ClassTime", "上課時間")%>
                        </div>
                        <div class="col-10 ContentB align-middle">
                              <aspxform:XDropDownList ID="txt2STimeH" runat="server" CssClass="w-10"/>
                              <aspxform:XLabel ID="XLabel2" runat="server">：</aspxform:XLabel>
                              <aspxform:XDropDownList ID="txt2STimeM" runat="server" CssClass="w-10"/>
                              <aspxform:XLabel ID="lblTo2" runat="server"></aspxform:XLabel>
                              <aspxform:XDropDownList ID="txt2ETimeH" runat="server" CssClass="w-10"/>
                              <aspxform:XLabel ID="XLabel3" runat="server">：</aspxform:XLabel>
                              <aspxform:XDropDownList ID="txt2ETimeM" runat="server" CssClass="w-10"/>

                             <aspxform:XTextBox ID="hidSClassTime" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                             <aspxform:XTextBox ID="hidEClassTime" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                              <%=PageLangs.Get("EForm002_ClassLocation", "上課地點")%>
                              
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtClassLocation" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm002_ExitTime", "預計離開辦公室時間")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtExitTime" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                              <%=PageLangs.Get("EForm002_ALLTim", "上課總時數")%>
                              
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtClassTime" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm002_ClassAmt", "訓練費用")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtTempClassAmt" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>

                            <aspxform:XTextBox ID="txtClassAmt" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                              <%=PageLangs.Get("EForm002_YearSubsidy", "年度可用總金額")%>
                              
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtTemp1" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>

                            <aspxform:XTextBox ID="txtYearSubsidy" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm002_ApplySubsidy", "申請補助金額")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtTempApplySubsidy" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>

                            <aspxform:XTextBox ID="txtApplySubsidy" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                              <%=PageLangs.Get("EForm002_ApprovedSubsidy", "核定補助金額")%>
                              
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtTempApprovedSubsidy" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>

                            <aspxform:XTextBox ID="txtApprovedSubsidy" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm002_AccumulatedSubsidy", "累計補助金額")%>
                        </div>
                        <div class="col-4 ContentA AlignL"> 
                            <aspxform:XTextBox ID="txtTemp2" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>

                            <aspxform:XTextBox ID="txtAccumulatedSubsidy" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                             <%=PageLangs.Get("EForm002_ClassType", "訓練類別")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="hidClassTypeDesc" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblClassType" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                <asp:ListItem Value="1" id="rblClassType_1" type="radio" name="ClassTypeOptions" Text="一般短期外訓" ></asp:ListItem>
                                <asp:ListItem Value="2" id="rblClassType_2" type="radio" name="ClassTypeOptions" Text="出國受訓" ></asp:ListItem>
                                <asp:ListItem Value="3" id="rblClassType_3" type="radio" name="ClassTypeOptions" Text="長期進修" ></asp:ListItem>
                                <asp:ListItem Value="4" id="rblClassType_4" type="radio" name="ClassTypeOptions" Text="專案培訓" ></asp:ListItem>
                                <asp:ListItem Value="5" id="rblClassType_5" type="radio" name="ClassTypeOptions" Text="其他" ></asp:ListItem>

                            </aspxform:XRadioButtonList>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm002_CreditsEarned", "本年度已修習學分")%>
                          
                        </div>
                        <div class="col-10 ContentA AlignL">
                          <aspxform:XTextBox ID="txtCreditsEarned" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm002_LearningGoals", "受訓之學習目的")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtLearningGoals" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder" style="display:none">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm002_QuitScript", "離職扣款說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtQuitScript" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                    </br>
                    <div class="not007">
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm002_caption_1", "依現行教育訓練程序書、外部訓練說明書之規定：")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm002_caption_2", "‧學分認列原則：(1) 每滿三小時認列一學分，未滿三小時者，依比例認列。 (2)單項課程與系列課程至多認列六學分。")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm002_caption_3", "‧請申請同仁檢附課程相關資訊(課程時間、大綱、辦訓單位、課程費用等)。")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm002_caption_4", "‧若訓練課程改期或取消，煩請申請同仁發送「資料異動申請單」。")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm002_caption_5", "‧外部訓練之費用由同仁先行支付；待結訓後憑簽核通過之「個人教育訓練報告書」及單據進行費用請款，語言課程須檢附出席率超過50%之證明")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm002_caption_6", "‧補助金額：(1) 一至四職等(含)同仁每年以不超過新台幣一萬元為原則。(2) 五職等(含)以上同仁每年以不超過新台幣二萬元為原則。(3) 超過年度補助金額者須於表單內詳述受訓需求，表單簽核至董事長審核，經董事長核准後，費用得由公司補助。(4) 語文課程費用得由公司補助二分之一，每年以不超過新臺幣一萬元為上限。")%>
                        </p>
                        <%--<p class="ListText font-red" style="color: #831E16">                        
                            <%= string.Format(PageLangs.Get("EForm002_caption_7", "‧國外受訓同仁須填寫國外訓練切結書；長期進修同仁及專案培訓同仁須填寫工作契約，並交人力資源一部{0}"), HRAssist3) %>
                            <%=PageLangs.Get("EForm002_caption_71", "歸檔。")%>                        
                        </p>--%>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm002_caption_7", "‧國外受訓同仁須填寫國外訓練切結書；長期進修同仁及專案培訓同仁須填寫工作契約，並交人力資源一部")%>  <%= HRAssist3 %><%= PageLangs.Get("EForm002_caption_71", "歸檔。") %>                        
                        </p>


                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm001_caption_8", "‧敬請於課程結束日往後算的一個月內發起「個人教育訓練報告書」，以利學分認列。")%>
                        </p>
                        <%--<p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm001_caption_9", "‧「敎育訓練補助同仁資格律定」說明：任職未滿一年的同仁如欲申請敎育訓練補助，需經主管推薦且經集團董事長同意。")%>
                        </p>--%>
                    </div>

                    <div class="mt-4">
                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
                
                <input type="hidden" id="hidBpStation" runat="server">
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
                ApplyShowUI();
                TOPCO.lockRejectForm();//20250519不開放修改

                var $applySubsidy = $('#txtApplySubsidy input[type="text"]');
                var $tempApplySubsidy = $('#txtTempApplySubsidy input[type="text"]');

                //var $TempClassAmt = $('#txtTempClassAmt input[type="text"]');
                //var TempClassAmtVal = $TempClassAmt.val().replace(/,/g, '');

                if ($applySubsidy.length && $tempApplySubsidy.length) {
                    var rawValue = $applySubsidy.val();
                    if (rawValue) {
                        var formattedValue = addThousandsSeparator(rawValue);
                        $tempApplySubsidy.val(formattedValue);
                    }
                }

                var $ClassAmt = $('#txtClassAmt input[type="text"]');
                var $tempClassAmt = $('#txtTempClassAmt input[type="text"]');
                if ($ClassAmt.length && $tempClassAmt.length) {
                    var rawValue = $ClassAmt.val();
                    if (rawValue) {
                        var formattedValue = addThousandsSeparator(rawValue);
                        $tempClassAmt.val(formattedValue);
                    }
                }
                

                //if ($("#hfTempDataDid").val() != "" && $("#hfTempDataDid").val() != undefined) {
                //    var val22 = $('#txtClassAmt input[type="text"]');
                //    var $txtClassAmt = $('#txtClassAmt input[type="text"]').val();
                //}

            });
            valueText = {
                titleFolioText: '<%= PageLangs.Get("eform002_titleFolioText", "個人教育訓練申請表 ")%>',
            };
            validateMsg = {
                NoClassNameValue: "<%= PageLangs.Get("eform002_NoClassName","課程名稱為必填！") %>",
                NoUnitValue: "<%= PageLangs.Get("eform002_NoUnit","授課單位為必填！") %>",
                NoAreaValue: "<%= PageLangs.Get("eform002_NoArea","受訓地點為必填！") %>",
                NoClassCategoryValue: "<%= PageLangs.Get("eform002_ClassCategory","課程類別為必填！") %>",
                NoClassDateValue: "<%= PageLangs.Get("eform002_NoClassDate","上課日期為必填！") %>",
                DateLateValue: "<%= PageLangs.Get("eform002_DateLate","上課開始日期不可晚於結束日期！") %>",
                TimeLateValue: "<%= PageLangs.Get("eform002_TimeLate","上課開始時間不可晚於結束時間！") %>",
                NoClassTimeValue: "<%= PageLangs.Get("eform002_NoClassTime","上課總時數為必填！") %>",
                NoClassTimeNumberValue: "<%= PageLangs.Get("eform002_NoClassTimeNumber","上課時數為必填！") %>",
                NoClassAmtValue: "<%= PageLangs.Get("eform002_NoClassAmt","訓練費用為必填！") %>",
                NoApplySubsidyValue: "<%= PageLangs.Get("eform002_NoApplySubsidy","申請補助金額為必填！") %>",
                NoLearningGoalsValue: "<%= PageLangs.Get("eform002_NoLearningGoals","受訓之學習目的為必填！") %>",
                alerttODAYValue: '<%= PageLangs.Get("EForm002_alerttODAYValue","所選日期必須在今天之後！") %>',
                AttachFilesValue: '<%= PageLangs.Get("EForm002_AttachFilesValueValue","「提醒：請上傳課程大綱(word, pdf皆可)」") %>',
                confirm9: '<%= PageLangs.Get("EForm002_confirm9","「提醒：單項課程最高認列6學分，如欲申報系列課程請選擇系列課程，並上傳上課大綱。」") %>',
                confirm10: '<%= PageLangs.Get("EForm002_confirm10","「您的申請金額加上累計補助金額，已超過當年度可用總金額；若有補助額度上問題請通知人資承辦.」") %>',
                txtSubClassNameValue: '<%= PageLangs.Get("EForm002_txtSubClassNameValue","系列課程名稱為必填!") %>',
                txtSubClassTimeValue: '<%= PageLangs.Get("EForm002_txtSubClassTimeValue","時數為必填!") %>',
                NoClassLocationValue: "<%= PageLangs.Get("eform002_NoClassLocation","上課地點為必填！") %>",
            };


            $(document).ready(function () {

                // 年度可用總金額千分位
                var $inputElement = $('#txtTemp1 input[type="text"]');
                if ($inputElement.length) {
                    var value = $inputElement.val().replace(/,/g, "").replace(/[^\d]/g, ""); // 先移除千分位
                    if (value !== "" && !isNaN(value)) {
                        $inputElement.val(Number(value).toLocaleString());
                    }
                }

                //var $inputElement = $('#txtYearSubsidy input[type="text"]');
                //if ($inputElement.length) {
                //    var value = $inputElement.val().replace(/,/g, "").replace(/[^\d]/g, ""); // 先移除千分位
                //    if (value !== "" && !isNaN(value)) {
                //        $inputElement.val(Number(value).toLocaleString());
                //    }
                //}

                // 累計補助金額
                var $inputAccumulatedSubsidy = $('#txtTemp2 input[type="text"]');
                if ($inputAccumulatedSubsidy.length) {
                    var valueA = $inputAccumulatedSubsidy.val().replace(/,/g, "").replace(/[^\d]/g, "");
                    if (valueA !== "" && !isNaN(valueA)) {
                        $inputAccumulatedSubsidy.val(Number(valueA).toLocaleString());
                    }
                }


                //var $inputAccumulatedSubsidy = $('#txtAccumulatedSubsidy input[type="text"]');
                //if ($inputAccumulatedSubsidy.length) {
                //    var valueA = $inputAccumulatedSubsidy.val().replace(/,/g, "").replace(/[^\d]/g, "");
                //    if (valueA !== "" && !isNaN(valueA)) {
                //        $inputAccumulatedSubsidy.val(Number(valueA).toLocaleString());
                //    }
                //}

                // 訓練費用、申請補助金額、核定補助金額
                function formatNumberInput($input) {
                    let value = $input.val().replace(/,/g, "").replace(/[^\d]/g, ""); // 移除逗號 & 非數字
                    if (value !== "" && !isNaN(value)) {
                        $input.val(Number(value).toLocaleString()); // 自動加上千分位
                    }
                }

                function restrictInputToNumbers(event) {
                    if (!/[0-9]/.test(event.key)) { // 控制輸入數值
                        event.preventDefault();
                    }
                }

                $('#txtClassAmt').hide();
                $('#txtApplySubsidy').hide();
                $('#txtApprovedSubsidy').hide();
                // 監聽多個輸入框
                let $inputs = $("#txtTempClassAmt input, #txtTempApplySubsidy input, #txtTempApprovedSubsidy input");
                //let $inputs = $("#txtClassAmt input, #txtApplySubsidy input, #txtApprovedSubsidy input");


                $inputs.on("input", function () {
                    formatNumberInput($(this));
                });

                $inputs.on("keypress", function (event) {
                    restrictInputToNumbers(event);
                });
                //小數點一位
                // 綁定 change 和 blur 事件
                $('#txtClassTime input').on('change blur', function () {
                    let val = parseFloat($(this).val());
                    if (!isNaN(val)) {
                        $(this).val(val.toFixed(1));
                    }
                });


            });


        </script>
    </form>
</body>
</html>
