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
        var masterTable = "FRM002";
        var d1Table = "FRM002_D1";
        var srv = new FRM002Service(_dbSrv);
        var _procSrv = new ProcessService();
        uceFormHeader.FormName = PageLangs.Get("eform002_FormName", "個人教育訓練申請表");
        lblTo2.Text= lblTo2.Text= PageLangs.Get("eform002_To", "至");
        var bpStation = GetBPstation();
        hidBpStation.Value = GetBPstation();
        //var hidCocode = LoginUser.CoCode;

        lblClassName.XDataBind = lblClassName.GetBPMBindingString(masterTable);
        lblUnit.XDataBind = lblUnit.GetBPMBindingString(masterTable);
        hidAreaName.XDataBind = hidAreaName.GetBPMBindingString(masterTable);
        rblArea.XDataBind = rblArea.GetBPMBindingString(masterTable);
        rblClassCategory.XDataBind = rblClassCategory.GetBPMBindingString(masterTable);
        hidSClassDate.XDataBind = hidSClassDate.GetBPMBindingString(masterTable);
        hidEClassDate.XDataBind = hidEClassDate.GetBPMBindingString(masterTable);
        lblSClassTime.XDataBind = lblSClassTime.GetBPMBindingString(masterTable);
        lblEClassTime.XDataBind = lblEClassTime.GetBPMBindingString(masterTable);
        lblClassLocation.XDataBind = lblClassLocation.GetBPMBindingString(masterTable);
        lblExitTime.XDataBind = lblExitTime.GetBPMBindingString(masterTable);
        lblClassTime.XDataBind = lblClassTime.GetBPMBindingString(masterTable);
        lblClassAmt.XDataBind = lblClassAmt.GetBPMBindingString(masterTable);
        lblYearSubsidy.XDataBind = lblYearSubsidy.GetBPMBindingString(masterTable);
        lblApplySubsidy.XDataBind = lblApplySubsidy.GetBPMBindingString(masterTable);
        txtApprovedSubsidy.XDataBind = txtApprovedSubsidy.GetBPMBindingString(masterTable);
        lblAccumulatedSubsidy.XDataBind = lblAccumulatedSubsidy.GetBPMBindingString(masterTable);
        hidClassTypeDesc.XDataBind = hidClassTypeDesc.GetBPMBindingString(masterTable);
        rblClassType.XDataBind = rblClassType.GetBPMBindingString(masterTable);
        txtCreditsEarned.XDataBind = txtCreditsEarned.GetBPMBindingString(masterTable);
        lblLearningGoals.XDataBind = lblLearningGoals.GetBPMBindingString(masterTable);
        txtQuitScript.XDataBind = txtQuitScript.GetBPMBindingString(masterTable);
        //txtClassTime.XDataBind = txtClassTime.GetBPMBindingString(masterTable);

        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);
        lblSubClassName.XDataBind = lblSubClassName.GetBPMBindingString(d1Table);
        lblSubClassTime.XDataBind = lblSubClassTime.GetBPMBindingString(d1Table);
        #endregion

        hidEClassDate.HiddenExpress = string.Format("javascript('genBuisnessTripDate',{0})", hidEClassDate.XDataBind);

        if (Request["did"] != null)//草稿
        {


        }

        //hidApplyScript.HiddenExpress = string.Format("javascript('hidApplyScriptValueChange',{0})", hidApplyScript.XDataBind);


        var formData = GetFormData<Form002Data>();
        var groupChairman=_procSrv.GetBPRoleUser(formData.FRM002.CoCode, "GroupChairman"); //集董

        //「是否需要經集團董事長簽核」選擇不需要，表單流程中有集團董事長，在集團董事長的前一個簽核者關卡顯示上呈按鈕
        if (formData.FRM002.HasReportToBtn == "true" && GetBPstation() == "C" && LoginUser.UserID.Equals(formData.FRM002.ReportToPreSigner))
        {
            uceFormApply.HasReportTo = false;
        }


        //目前簽核者為集團董事長(簽核角色：GroupChairman)，簽核按鈕顯示同意、瞭解和退件
        if (GetBPstation() == "C" && LoginUser.UserID.Equals(groupChairman))
        {
            uceFormApply.HasUnderstand = true;
        }


        if (bpStation == "F") {//F-行政人員，需要上傳印鑑圖檔
            uceFormFileUpload.ReadOnly = false;
        }

        //dtpOldSealTakeDate.Enabled = true;
        //txtNewASNO.Enabled = true;
        if (bpStation == "J") {
            //dtpOldSealTakeDate.Enabled = true;
            //txtNewASNO.Enabled = true;
        }


        InitializeLang();
        Bind(srv);
    }
    private void Bind(FRM002Service srv)
    {

        if (LoginUser.CoCode == "Z" || LoginUser.CoCode =="T")
        {

        }
        else if (LoginUser.CoCode == "M") {

        }
        else
        {

        }




    }


    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {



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
    <script src="../../scripts/eForm/eform002.js?20250113005"></script>

    <style>
    .not00777 .SubTitle {
        display: flex;
        align-items: center;
    }

    .not00777 .SubTitle .label {
        margin-right: 10px;
        white-space: nowrap; /* 確保文字不會換行 */
    }

    .not00777 .SubTitle .radioList {
        display: inline-block;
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
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="A" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <br />
                    <!-- 各表單內容 -->
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm002_lblClassNameTitle", "課程名稱")%>
                          
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XLabel ID="lblClassName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span> 
                           <%=PageLangs.Get("EForm002_UnitTitlee", "授課單位")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XLabel ID="lblUnit" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                     <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                           <%=PageLangs.Get("EForm002_AreaTitle", "受訓地點")%>
                        </div>
                        <div class="col-4 ContentB align-items-center">
                            <aspxform:XTextBox ID="hidAreaName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblArea" runat="server" Enabled="false"  RepeatDirection="Horizontal" >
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
                            <aspxform:XRadioButtonList ID="rblClassCategory" runat="server" Enabled="false" RepeatDirection="Horizontal" >
                                <asp:ListItem Value="S" id="rblClassCategory_1" type="radio" name="ClassCategoryOptions" Text="單一課程" Selected="True" ></asp:ListItem>
                                <asp:ListItem Value="M" id="rblClassCategory_2" type="radio" name="ClassCategoryOptions" Text="系列課程" ></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                        <div class="col-2 Title bg-gray">
    

                        </div>
                        <div class="col-4 ContentA AlignL">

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
                                <td class="tg-0pky"><uc3:ucHtmlText ID="lblSubClassName" runat="server" /></td> 
                                <td class="tg-0pky"><aspxform:XLabel ID="lblSubClassTime" runat="server"></aspxform:XLabel></td> 
                                
                    
                            </tr>
                        </tbody>
                    </table>
                        </div>

                    

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                           <%=PageLangs.Get("lblClassDate", "上課日期")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                             <aspxform:XTextBox ID="hidSClassDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidEClassDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                           <%=PageLangs.Get("EForm002_ClassTime", "上課時間")%>
                        </div>
                        <div class="col-10 ContentB align-middle">
                              <aspxform:XLabel ID="lblSClassTime" runat="server"></aspxform:XLabel>
                          
                            <aspxform:XLabel ID="lblTo2" runat="server"></aspxform:XLabel>
                           
                            <aspxform:XLabel ID="lblEClassTime" runat="server">：</aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                              <%=PageLangs.Get("EForm002_ClassLocation", "上課地點")%>
                              
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblClassLocation" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm002_ExitTime", "預計離開辦公室時間")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblExitTime" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                              <%=PageLangs.Get("EForm002_ALLTim", "上課總時數")%>
                              
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblClassTime" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm002_ClassAmt", "訓練費用")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblClassAmt" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                              <%=PageLangs.Get("EForm002_YearSubsidy", "年度可用總金額")%>
                              
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblYearSubsidy" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm002_ApplySubsidy", "申請補助金額")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblApplySubsidy" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                              <%=PageLangs.Get("EForm002_ApprovedSubsidy", "核定補助金額")%>
                              
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtApprovedSubsidy" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm002_AccumulatedSubsidy", "累計補助金額")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblAccumulatedSubsidy" runat="server"></aspxform:XLabel>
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
                                <asp:ListItem Value="1" id="rblClassType_3" type="radio" name="ClassTypeOptions" Text="長期進修" ></asp:ListItem>
                                <asp:ListItem Value="2" id="rblClassType_4" type="radio" name="ClassTypeOptions" Text="專案培訓" ></asp:ListItem>
                                <asp:ListItem Value="2" id="rblClassType_5" type="radio" name="ClassTypeOptions" Text="其他" ></asp:ListItem>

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
                            <aspxform:XLabel ID="lblLearningGoals" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder">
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
                            <%=PageLangs.Get("EForm002_caption_1", "依現行教育訓練程序書之規定：")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm002_caption_2", "‧學分認列原則：(1) 每滿三小時認列一學分，未滿三小時者，依比例認列。 (2)單項課程與系列課程至多認列六學分。")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm002_caption_3", "‧申請表須附資料：請申請同仁上傳課程相關資訊(課程時間、大綱、辦訓單位等)。")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm002_caption_4", "‧若訓練課程改期或取消，煩請申請同仁發送「資料異動申請單」。")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm002_caption_5", "‧外部訓練之費用由同仁先行支付；待結訓後憑簽核通過之「個人教育訓練報告書」進行費用請款。")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm002_caption_6", "‧補助金額：(1) 一至四職等同仁每年以不超過新台幣一萬元為原則。(2) 五職等(含)以上同仁每年以不超過新台幣二萬元為原則。(3) 超過年度補助金額者須於表單內詳述受訓需求，表單簽核至集團董事長審核，經集團董事長核准後，費用得由公司補助。")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm001_caption_7", "‧國外受訓同仁須填寫國外訓練切結書；長期進修同仁及專案培訓同仁須填寫工作契約，並交人力資源一部黃敏茹歸檔。")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm001_caption_8", "‧敬請於課程結束日往後算的一個月內發起「個人教育訓練報告書」，以利學分認列。")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm001_caption_9", "‧「敎育訓練補助同仁資格律定」說明：任職未滿一年的同仁如欲申請敎育訓練補助，需經主管推薦且經集團董事長同意。")%>
                        </p>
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
            </section>


            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidIsShowApproveType" runat="server" />
                <input type="hidden" id="hidCocode" runat="server">
                <input type="hidden" id="hidIsReportToChairman" runat="server" />
                <input type="hidden" id="hidGroupChairman" runat="server">
            </div>
            <div Style="display: none">
                <aspxform:XLabel ID="hidApplyScript" runat="server" style="display: none;"></aspxform:XLabel>
                <aspxform:XLabel ID="hidOldSealUsage" runat="server" style="display: none;"></aspxform:XLabel>
                <aspxform:XLabel ID="hidApplySealType" runat="server" style="display: none;"></aspxform:XLabel>
                <aspxform:XLabel ID="hidApplySeal" runat="server" style="display: none;"></aspxform:XLabel>
                <aspxform:XLabel ID="hidmultiCustodians" runat="server" style="display: none;"></aspxform:XLabel>
                <aspxform:XLabel ID="hidisControl" runat="server" style="display: none;"></aspxform:XLabel>
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return approveDoTransaction(data);
            };

            TOPCO.FnBeforeSubmit = function (data) {
                debugger;
                //送件前事件
                return approveDoTransaction(data);
            };

            TOPCO.FnsReady.push(function (data) {
                //表單載入後事件
                debugger;
                var bpStation = $("#hidBpStation").val();
                //ApproveShowUI();

                //轉成千分位顯示的欄位
                function formatNumberWithCommas(selector) {
                    $(selector).each(function () {
                        var value = $(this).text().trim();
                        if ($.isNumeric(value)) {
                            $(this).text(parseFloat(value).toLocaleString());
                        }
                    });
                }
                // 呼叫函式並傳入所有要轉成千分位顯示的欄位
                $(document).ready(function () {
                    formatNumberWithCommas("#lblYearSubsidy .yz-xform-field-label, #lblClassAmt .yz-xform-field-label, #lblApplySubsidy .yz-xform-field-label, #lblAccumulatedSubsidy .yz-xform-field-label");
                });


                //千分位方法2
                //var $lblYearSubsidy = $("#lblYearSubsidy .yz-xform-field-label");
                //var num = parseInt($lblYearSubsidy.text().replace(/,/g, ''), 10);
                //if (!isNaN(num)) {
                //    $lblYearSubsidy.text(num.toLocaleString());
                //}
                //var $lblClassAmt = $("#lblClassAmt .yz-xform-field-label");
                //var lblApplySubsidy = $("#lblApplySubsidy .yz-xform-field-label");
                //var lblAccumulatedSubsidy = $("#lblAccumulatedSubsidy .yz-xform-field-label");


                //$("#OldSealUsageF_div").show();
                //var Cocode = $("#hidCocode").val();
                //if (Cocode == "Z") {
                //    $("#div_DesignRemarkZ").show();
                //    $("#div_DesignRemarkA").hide();

                //}
                //else {
                //    $("#div_DesignRemarkZ").hide();
                //    $("#div_DesignRemarkA").show();
                //}

                //$("#txtOldSealTakeDate").prop("disabled", false);
                //if (bpStation == 'J') {
                //    $("#txtOldSealTakeDate").prop("disabled", false);

                //}


            });
            TOPCO.FnAfterPost = function (data) {
                //送件提交後事件              
            };
            TOPCO.FnAfterRecedeApply = function (data) {
                //退件給申請人事件  
            };
            TOPCO.FnAfterRecedeOther = function (data) {
                //退件給非申請人事件
            };

            //必填欄位
            validateMsg = {
                NoClassNameValue: "<%= PageLangs.Get("eform002_NoClassName","課程名稱為必填！") %>",
                NoUnitValue: "<%= PageLangs.Get("eform002_NoUnit","授課單位為必填！") %>",
                NoAreaValue: "<%= PageLangs.Get("eform002_NoArea","受訓地點為必填！") %>",
                NoClassDateValue: "<%= PageLangs.Get("eform002_NoClassDate","上課日期為必填！") %>",
                NoClassTimeValue: "<%= PageLangs.Get("eform002_NoClassTime","上課總時數為必填！") %>",
                NoClassAmtValue: "<%= PageLangs.Get("eform002_NoClassTime","訓練費用為必填！") %>",
                NoApplySubsidyValue: "<%= PageLangs.Get("eform002_NoApplySubsidy","申請補助金額為必填！") %>",
                NoLearningGoalsValue: "<%= PageLangs.Get("eform002_NoLearningGoals","受訓之學習目的為必填！") %>",
                alerttODAYValue: '<%= PageLangs.Get("EForm002_alerttODAYValue","所選日期必須在今天之後！") %>',

            };

        </script>
    </form>

</body>
</html>
