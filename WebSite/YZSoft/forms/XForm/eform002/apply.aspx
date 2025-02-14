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
        var masterTable = "FRM002";
        var d1Table = "FRM002_D1";
        var srv = new FRM002Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform002_FormName", "個人教育訓練申請表");
        Area1Text.InnerText = PageLangs.Get("eform002_Area1", "國內");
        Area2Text.InnerText = PageLangs.Get("eform002_Area2", "國外");
        lblClassNameTitle.InnerText = PageLangs.Get("eform002_ClassName", "課程名稱");
        lblUnitTitle.InnerText = PageLangs.Get("eform002_Unit", "主辦單位");
        lblAreaTitle.InnerText = PageLangs.Get("eform002_Area", "受訓地點");
        lblAreaDescTitle.InnerText = PageLangs.Get("eform002_AreaDesc", "受訓地點說明");
        lblClassDateTitle.InnerText = PageLangs.Get("eform002_ClassDate", "上課日期");
        lblClassTimeTitle.InnerText = PageLangs.Get("eform002_ClassTime", "上課時間");
        lblClassTimeNumberTitle.InnerText = PageLangs.Get("eform002_ClassNumber", "上課時數");
        lblTeacherTitle.InnerText = PageLangs.Get("eform002_Teacher", "講師姓名");

        lblTotalEmpnoTitle.InnerText = PageLangs.Get("eform002_TotalEmpno", "受訓總人數");
        lblClassAmtTitle.InnerText = PageLangs.Get("eform002_ClassAmt", "預計訓練總費用");
        lblSubsidyTitle.InnerText = PageLangs.Get("eform002_Subsidy", "預計每人訓練費用");
        lblTo.Text= lblTo2.Text= PageLangs.Get("eform002_To", "至");


        lblDeferNote.InnerText = PageLangs.Get("eform002_Note", "注意事項：");
        lblDeferNote1.InnerText = PageLangs.Get("eform002_DeferNote1", "1.此表單適用於專案類集體受訓申請用，由部門窗口或人資承辦人統一發起。");
        lblDeferNote2.InnerText = PageLangs.Get("eform002_DeferNote2", "2.外訓分攤費用登錄至個人年度教育訓練累計補助金額。");
        lblDeferNote3.InnerText = PageLangs.Get("eform002_DeferNote3", "3.依據教育訓練程序書之規定： ");
        lblDeferNote3_1.InnerText = PageLangs.Get("eform002_DeferNote3_1", "(1)受訓後一年內自動離職者，無條件賠償訓練期間所有公司補助之訓練費用。");
        lblDeferNote3_2.InnerText = PageLangs.Get("eform002_DeferNote3_2", "(2)受訓後三年內自動離職者，無條件賠償訓練期間所有公司補助之訓練費用之二分之一。");
        lblDeferNote4.InnerText = PageLangs.Get("eform002_DeferNote4", "4.得依訓練總時數核定給予學習護照學分。");
        lblDeferNote5.InnerText = PageLangs.Get("eform002_DeferNote5", "5.得視需要另行簽訂【工作契約】。");

        txtClassName.XDataBind = txtClassName.GetBPMBindingString(masterTable);
        txtUnit.XDataBind = txtUnit.GetBPMBindingString(masterTable);
        hidArea.XDataBind = hidArea.GetBPMBindingString(masterTable);
        txtAreaDesc.XDataBind = txtAreaDesc.GetBPMBindingString(masterTable);
        dtpSClassDate.XDataBind = dtpSClassDate.GetBPMBindingString(masterTable);
        dtpEClassDate.XDataBind = dtpEClassDate.GetBPMBindingString(masterTable);
        hidSClassTime.XDataBind = hidSClassTime.GetBPMBindingString(masterTable);
        hidEClassTime.XDataBind = hidEClassTime.GetBPMBindingString(masterTable);
        txtClassTime.XDataBind = txtClassTime.GetBPMBindingString(masterTable);
        txtTeacher.XDataBind = txtTeacher.GetBPMBindingString(masterTable);
        hidTotalEmpno.XDataBind = hidTotalEmpno.GetBPMBindingString(masterTable);
        txtClassAmt.XDataBind = txtClassAmt.GetBPMBindingString(masterTable);
        lblSubsidy.XDataBind = lblSubsidy.GetBPMBindingString(masterTable);
        hidCalClassAmt.XDataBind = hidCalClassAmt.GetBPMBindingString(masterTable);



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
        UserBind(srv);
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
<%--    <script src="../../scripts/eForm/eform002.min.js?20150117"></script>--%>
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
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <label id="lblClassNameTitle" runat="server"/>  
                          
                        </div>
                        <div class="col-10 ContentA AlignL">
                          <aspxform:XTextBox ID="txtClassName" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <label id="lblUnitTitle" runat="server"/>  
                           
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XTextBox ID="txtUnit" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>

                     <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                             <label id="lblAreaTitle" runat="server"/>  
                           
                        </div>
                        <div class="col-4 ContentB align-items-center">
                            <div class="col-12 tr-box">
                                            <div class="form-check form-check-inline">
                                                <input class="form-check-input" runat="server" type="radio" name="rdoArea" id="rdoArea1">
                                                <label class="form-check-label" runat="server" id="Area1Text" for="rdoArea1"></label>
                                            </div>
                                            <div class="form-check form-check-inline">
                                                <input class="form-check-input" runat="server" type="radio" name="rdoArea" id="rdoArea2">
                                                <label class="form-check-label" runat="server" id="Area2Text" for="rdoArea2"></label>
                                            </div>
                                         </div>
                             
                              <aspxform:XTextBox ID="hidArea" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>

                        </div>
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <label id="lblAreaDescTitle" runat="server"/> 


                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtAreaDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                              <label id="lblClassDateTitle" runat="server"/> 
                           
                        </div>
                        <div class="col-10 ContentA AlignL">
                             <aspxform:XDateTimePicker ID="dtpSClassDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                              <aspxform:XLabel ID="lblTo" runat="server"></aspxform:XLabel>
                             <aspxform:XDateTimePicker ID="dtpEClassDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                          
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                             <label id="lblClassTimeTitle" runat="server"/> 
                           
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
                             <span class="font-red">*</span>
                              <label id="lblClassTimeNumberTitle" runat="server"/> 
                              
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtClassTime" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                             <aspxform:XTextBox ID="hidClassTime" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <label id="lblTeacherTitle" runat="server"/> 
                           
                         
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtTeacher" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                    </div>



                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                             <label id="lblTotalEmpnoTitle" runat="server"/> 
                           
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XLabel ID="lblTempTotalEmpno" runat="server"></aspxform:XLabel>
                             <aspxform:XTextBox ID="hidTotalEmpno" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                             <label id="lblClassAmtTitle" runat="server"/> 
                             
                          
                        </div>
                        <div class="col-4 ContentA AlignL">
                             <aspxform:XTextBox ID="txtClassAmt" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidCalClassAmt" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                             <label id="lblSubsidyTitle" runat="server"/> 
                            
                           
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblSubsidy" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="mt-4">
                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <div id="DeferNote" class="justify-content-start">
                            <h2 class="SubTitle" id="lblDeferNote" runat="server"/>
                            <p class="ListText font-red" runat="server">                            
                                     <label id="lblDeferNote1" runat="server" style="margin-left: 14px;"/>                        
                            </p>
                            <p class="ListText font-red" runat="server">                            
                                      <label id="lblDeferNote2" runat="server" style="margin-left: 14px;"/>                      
                            </p>                         
                            <p class="ListText font-red" runat="server">                            
                                     <label id="lblDeferNote3" runat="server" style="margin-left: 14px;"/>                         
                            </p>
                             <p class="ListText font-red" runat="server">
                                 <label id="lblDeferNote3_1" runat="server" style="margin-left: 25px;" />
                             </p>
                             <p class="ListText font-red" runat="server">
                                 <label id="lblDeferNote3_2" runat="server" style="margin-left: 25px;" />
                             </p>
                            <p class="ListText font-red" runat="server">                            
                                     <label id="lblDeferNote4" runat="server" style="margin-left: 14px;"/>                                                           
                            </p>
                            <p class="ListText font-red" runat="server">                            
                                     <label id="lblDeferNote5" runat="server" style="margin-left: 14px;"/>                                                           
                            </p>
                    </div>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return applyDoTransaction(data);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return applyDoTransaction(data);
            }

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                ApplyShowUI();
                TOPCO.lockRejectForm();
            });
            validateMsg = {
                NumberOfPeopleValue: "<%= PageLangs.Get("eform002_NumberOfPeople","人") %>",
                EmpnoExistsValue: "<%= PageLangs.Get("eform002_EmpnoExists","該受訓人員已存在！") %>",
                NanClassTimeNumberValue: "<%= PageLangs.Get("eform002_ClassTimeNanNumber","上課時數需為數字！") %>",
                NanNumberValue: "<%= PageLangs.Get("eform002_NanNumber","預計訓練費用需為數字！") %>",
                MaxNumberValue: "<%= PageLangs.Get("eform002_MaxNumber","預計訓練費金額超出上限！") %>",
                DateLateValue: "<%= PageLangs.Get("eform002_DateLate","上課開始日期不可晚於結束日期！") %>",
                TimeLateValue: "<%= PageLangs.Get("eform002_TimeLate","上課開始時間不可晚於結束時間！") %>",
                NoClassNameValue: "<%= PageLangs.Get("eform002_NoClassName","課程名稱為必填！") %>",
                NoUnitValue: "<%= PageLangs.Get("eform002_NoUnit","主辦單位為必填！") %>",
                NoAreaValue: "<%= PageLangs.Get("eform002_NoArea","受訓地點為必填！") %>",
                NoAreaDescValue: "<%= PageLangs.Get("eform002_NoAreaDesc","受訓地點說明為必填！") %>",
                NoClassDateValue: "<%= PageLangs.Get("eform002_NoClassDate","上課日期為必填！") %>",
                NoClassTimeValue: "<%= PageLangs.Get("eform002_NoClassTime","上課時間為必填！") %>",
                NoClassTimeNumberValue: "<%= PageLangs.Get("eform002_NoClassTimeNumber","上課時數為必填！") %>",
                NoTeacherValue: "<%= PageLangs.Get("eform002_NoTeacher","講師姓名為必填！") %>",
                NoTotalEmpnoValue: "<%= PageLangs.Get("eform002_NoTotalEmpno","請選擇受訓學員名單！") %>",
                NoClassAmtValue: "<%= PageLangs.Get("eform002_NoClassAmt","預計訓練總費用為必填！") %>",
            };
        </script>
    </form>
</body>
</html>
