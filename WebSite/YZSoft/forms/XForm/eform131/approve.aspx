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
        var masterTable = "FRM131";
        var d1Table = "FRM131_D1";
        var formData = GetFormData<Form131Data>();
        var srv = new FRM131Service(_dbSrv);
        var BPstation=GetBPstation();
        uceFormHeader.FormName = PageLangs.Get("eform131_FormName", "集體教育訓練報告書");
        lblTableTitle.InnerText = PageLangs.Get("eform131_ClassName", "教育訓練申請表");
        lblClassAttributeTitle.InnerText = PageLangs.Get("eform131_ClassName", "訓練屬性");
        lblClassTypeTitle.InnerText = PageLangs.Get("eform131_ClassName", "訓練類別");
        lblClassNameTitle.InnerText = PageLangs.Get("eform131_ClassName", "課程名稱");
        lblClassDateTitle.InnerText = PageLangs.Get("eform131_ClassDate", "上課日期");
        lblClassEmpnoTitle.InnerText = PageLangs.Get("eform131_TrainList", "實際受訓學員名單");
        lblTotalEmpnoTitle.InnerText = PageLangs.Get("eform131_TotalEmpno", "受訓總人數");
        lblTeacherTitle.InnerText = PageLangs.Get("eform131_Teacher", "講師姓名");
        lblUnitTitle.InnerText = PageLangs.Get("eform131_Unit", "主辦單位");
        lblAreaTitle.InnerText = PageLangs.Get("eform131_Area", "訓練地點");
        lblAreaDescTitle.InnerText = PageLangs.Get("eform131_AreaDesc", "訓練地點說明");
        lblClassAmtTitle.InnerText = PageLangs.Get("eform131_ClassAmt", "實際訓練總費用");
        lblSubsidyTitle.InnerText = PageLangs.Get("eform131_Subsidy", "預計每人訓練費用");
        lblClassTimeTitle.InnerText = PageLangs.Get("eform131_ClassNumber", "實際訓練時數");
        lblScoreTitle.InnerText = PageLangs.Get("eform131_ClassNumber", "核定學分數");
        lblQuitScriptTitle.InnerText = PageLangs.Get("eform131_QuitScript", "離職扣款說明");


        lblTo.Text= PageLangs.Get("eform131_To", "至");

        lblcocodeTitle.InnerText=PageLangs.Get("eform131_Cocode", "公司別");
        lblempnoTitle.InnerText=PageLangs.Get("eform131_Empno", "員工編號");
        lblempnamecTitle.InnerText=PageLangs.Get("eform131_Empname", "員工姓名");
        lbldeptnoTitle.InnerText=PageLangs.Get("eform131_Deptno", "部門編號");
        lbldeptabbvTitle.InnerText=PageLangs.Get("eform131_Deptname", "部門名稱");
        lblTrainAmtTitle.InnerText=PageLangs.Get("eform131_Deptname", "受訓金額");
        Area1Text.InnerText = PageLangs.Get("eform131_Area1", "國內");
        Area2Text.InnerText = PageLangs.Get("eform131_Area2", "國外");
        lblDeferNote.InnerText = PageLangs.Get("eform131_Note", "注意事項：");
        lblDeferNote1.InnerText = PageLangs.Get("eform131_DeferNote1", "1.請點選課程名稱，由系統自動帶出課程資訊。");
        lblDeferNote2.InnerText = PageLangs.Get("eform131_DeferNote2", "2.學分數由人資單位核定。");
        lblDeferNote3.InnerText = PageLangs.Get("eform131_DeferNote3", "3.請檢附課程簽到表、課程講義、課程成效評估(測驗、報告或作業，擇一)。");
        lblDeferNote4.InnerText = PageLangs.Get("eform131_DeferNote4", "4.外訓分攤費用登錄至個人每年度教育訓練累計補助金額。");
        lblDeferNote5.InnerText = PageLangs.Get("eform131_DeferNote5", "5.*號表示該同仁於申請書無列舉者。");

        lbl1.InnerText = PageLangs.Get("eform131_DeferNote5", "第一組：");
        lbl2.InnerText = PageLangs.Get("eform131_DeferNote5", "第二組：");

        hidFormName.XDataBind = hidFormName.GetBPMBindingString(masterTable);
        hidFormUrl.XDataBind = hidFormUrl.GetBPMBindingString(masterTable);
        hidClassAttribute.XDataBind = hidClassAttribute.GetBPMBindingString(masterTable);
        hidClassType.XDataBind = hidClassType.GetBPMBindingString(masterTable);
        lblClassTypeDesc.XDataBind = lblClassTypeDesc.GetBPMBindingString(masterTable);
        lblClassName.XDataBind = lblClassName.GetBPMBindingString(masterTable);
        hidTotalEmpno.XDataBind = hidTotalEmpno.GetBPMBindingString(masterTable);
        lblTeacher.XDataBind = lblTeacher.GetBPMBindingString(masterTable);
        lblUnit.XDataBind = lblUnit.GetBPMBindingString(masterTable);
        hidArea.XDataBind = hidArea.GetBPMBindingString(masterTable);
        lblAreaDesc.XDataBind = lblAreaDesc.GetBPMBindingString(masterTable);
        lblClassAmt.XDataBind = lblClassAmt.GetBPMBindingString(masterTable);
        lblSubsidy.XDataBind = lblSubsidy.GetBPMBindingString(masterTable);
        lblClassTime.XDataBind = lblClassTime.GetBPMBindingString(masterTable);
        dtpBackDateFirst.XDataBind = dtpBackDateFirst.GetBPMBindingString(masterTable);
        dtpBackDateSecond.XDataBind = dtpBackDateSecond.GetBPMBindingString(masterTable);
        txtBackPercentageFirst.XDataBind = txtBackPercentageFirst.GetBPMBindingString(masterTable);
        txtBackPercentageSecond.XDataBind = txtBackPercentageSecond.GetBPMBindingString(masterTable);
        uctQuitScript.XDataBind = uctQuitScript.GetBPMBindingString(masterTable);
        if (BPstation == "A"|| BPstation == "C")
        {
            txtScore.XDataBind = txtScore.GetBPMBindingString(masterTable);
        }
        else
        {
            lblScore.XDataBind = lblScore.GetBPMBindingString(masterTable);
        }
        hidCalScore.XDataBind = hidCalScore.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        lblTrainCocode.XDataBind = lblTrainCocode.GetBPMBindingString(d1Table);
        lblTrainEmpno.XDataBind = lblTrainEmpno.GetBPMBindingString(d1Table);
        lblTrainEmpname.XDataBind = lblTrainEmpname.GetBPMBindingString(d1Table);
        lblTrainDeptno.XDataBind = lblTrainDeptno.GetBPMBindingString(d1Table);
        lblTrainDeptname.XDataBind = lblTrainDeptname.GetBPMBindingString(d1Table);
        lblTrainAmt.XDataBind = lblTrainAmt.GetBPMBindingString(d1Table);

        if (BPstation == "A" || BPstation == "C")
        {
            hidCalScore.Express = string.Format("javascript('ScoreChange',{0})", txtScore.XDataBind);
        }

        if (Request["tid"] != null && Request["pid"] != null)
        {
            hidBpStation.Value = BPstation;
        }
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
    <script src="../../scripts/eForm/Numeral.js"></script>
   <%-- <script src="../../scripts/eForm/eform131.min.js"></script>--%>
     <script src="../../scripts/eForm/eform131.js?11213322223232"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <label id="lblTableTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentA AlignL">                          
                                <a id="lblAttach" runat="server" target="_blank"/>  
                                <aspxform:XTextBox ID="hidFormName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblClassAttributeTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XLabel ID="lblClassAttribute" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidClassAttribute" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblClassTypeTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XLabel ID="lblClassTypeDesc" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidClassType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblClassNameTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XLabel ID="lblClassName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblClassDateTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XLabel ID="lblSClassDate" runat="server"></aspxform:XLabel>                                                     
                            <aspxform:XLabel ID="lblTo" runat="server"></aspxform:XLabel>
                             <aspxform:XLabel ID="lblEClassDate" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblClassEmpnoTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB BrText">
                           
                            <div class="w-100">
                                <table id="tableD1" runat="server" class="table table-bordered">
                                    <thead>
                                        <tr class="text-center table-secondary">
                                            <td style="display: none"></td>

                                            <td class="TBborder align-middle" style="width: 14.2%">
                                                <label id="lblcocodeTitle" runat="server" />

                                            </td>
                                            <td class="TBborder align-middle" style="width: 14.2%">
                                                <label id="lblempnoTitle" runat="server" />

                                            </td>
                                            <td class="TBborder align-middle" style="width: 14.2%">
                                                <label id="lblempnamecTitle" runat="server" />

                                            </td>
                                            <td class="TBborder align-middle" style="width: 14.2%">
                                                <label id="lbldeptnoTitle" runat="server" />

                                            </td>
                                            <td class="TBborder align-middle" style="width: 14.2%">
                                                <label id="lbldeptabbvTitle" runat="server" />

                                            </td>
                                            <td class="TBborder align-middle" style="width: 14.2%">
                                                <label id="lblTrainAmtTitle" runat="server" />

                                            </td>

                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr id="rowD1" class="bg-white text-center">
                                            <td class="Tb-middle TBborder" style="display: none">
                                                <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                            </td>
                                            
                                            <td class="align-middle TBborder" style="width: 14.2%">
                                                <aspxform:XLabel ID="lblTrainCocode" name="lblTrainCocode" runat="server"></aspxform:XLabel>
                                            </td>
                                            <td class="align-middle TBborder" style="width: 14.2%">
                                                <aspxform:XLabel ID="lblTrainEmpno" name="lblTrainEmpno" runat="server"></aspxform:XLabel>
                                            </td>
                                            <td class="align-middle TBborder" style="width: 14.2%">
                                                <aspxform:XLabel ID="lblTrainEmpname" name="lblTrainEmpname" runat="server"></aspxform:XLabel>
                                            </td>
                                            <td class="align-middle TBborder" style="width: 14.2%">
                                                <aspxform:XLabel ID="lblTrainDeptno" name="lblTrainDeptno" runat="server"></aspxform:XLabel>
                                            </td>
                                            <td class="align-middle TBborder" style="width: 14.2%">
                                                <aspxform:XLabel ID="lblTrainDeptname" name="lblTrainDeptname" runat="server"></aspxform:XLabel>
                                            </td>
                                            <td class="align-middle TBborder" style="width: 14.2%">
                                                <aspxform:XLabel ID="lblTrainAmt" name="lblTrainAmt" runat="server"></aspxform:XLabel>
                                            </td>

                                        </tr>


                                    </tbody>
                                </table>

                            </div>
                           
                        </div>
                    </div>


                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblTotalEmpnoTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XLabel ID="lblTempTotalEmpno" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidTotalEmpno" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblTeacherTitle" runat="server" />
                        </div>
                        <div class="col-4 ContentA AlignL">
                             <aspxform:XLabel ID="lblTeacher" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <label id="lblUnitTitle" runat="server" />
                        </div>
                        <div class="col-4 ContentA AlignL">
                             <aspxform:XLabel ID="lblUnit" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblAreaTitle" runat="server" />
                        </div>
                        <div class="col-4 ContentB align-items-center">
                            <div class="col-12 tr-box">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" runat="server" type="radio" name="rdoArea" id="rdoArea1" disabled>
                                    <label class="form-check-label" runat="server" id="Area1Text" for="rdoArea1"></label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" runat="server" type="radio" name="rdoArea" id="rdoArea2" disabled>
                                    <label class="form-check-label" runat="server" id="Area2Text" for="rdoArea2"></label>
                                </div>
                            </div>
                            <aspxform:XTextBox ID="hidArea" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>

                        </div>
                        <div class="col-2 Title bg-gray">
                            <label id="lblAreaDescTitle" runat="server" />
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblAreaDesc" runat="server"></aspxform:XLabel>
                           
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblClassAmtTitle" runat="server" />
                        </div>
                        <div class="col-4 ContentA AlignL">
                           <aspxform:XLabel ID="lblClassAmt" runat="server"></aspxform:XLabel>   
                        </div>
                        <div class="col-2 Title bg-gray">
                            <label id="lblSubsidyTitle" runat="server" />
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XLabel ID="lblSubsidy" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblClassTimeTitle" runat="server" />
                        </div>
                        <div class="col-4 ContentA AlignL">
                           <aspxform:XLabel ID="lblClassTime" runat="server">：</aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                             <span  id="ScoreStar" class="font-red d-none">*</span>
                            <label id="lblScoreTitle" runat="server" />
                        </div>
                        <div name="CaseAC" class="col-4 ContentA AlignL d-none">
                             <aspxform:XTextBox ID="txtScore" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-15"></aspxform:XTextBox>
                             <aspxform:XTextBox ID="hidCalScore" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                        </div>
                        <div name="CaseOther" class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblScore" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblQuitScriptTitle" runat="server" />
                        </div>
                     
                        <div class="col-10 ContentB BrText" >
                            <div id="CaseFinish" class="w-100">
                               
                                    <table class="table" style="border:1px solid #ffffff">
                                        <tbody>
                                                 <tr class="text-left">
                                                            <td style="border-top:1px solid #ffffff;padding-left: 4px">
                                                                <label id="lbl1" runat="server" />
                                                                 <aspxform:XDateTimePicker ID="dtpBackDateFirst" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                                                               
                                                                 <aspxform:XTextBox ID="txtBackPercentageFirst" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                                 %
                                                            </td>
                                                 </tr>
                                                 <tr class="text-left">
                                                             <td style="padding-left: 4px">
                                                                  <label id="lbl2" runat="server" />
                                                                  <aspxform:XDateTimePicker ID="dtpBackDateSecond" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                                                                  <aspxform:XTextBox ID="txtBackPercentageSecond" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                                                 %
                                                             </td>
                                                 </tr>
                                        </tbody>
                                    </table>
                                  </div>
                              <uc3:ucHtmlText ID="uctQuitScript" runat="server" />   
                        </div>


                    </div>

                    <aspxform:XTextBox ID="hidSClassTime" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidEClassTime" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <input type="hidden" id="hidBpStation" runat="server">

                    <div class="mt-4">
                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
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
		};

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return approveDoTransaction(data);
		};
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApproveShowUI();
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
            validateMsg = {
                NanNumberValue: "<%= PageLangs.Get("eform130_NanNumber","核定學分數需為數字！") %>",
                ClassAttribute1Value: "<%= PageLangs.Get("eform130_NumberOfPeople","內訓") %>",
                ClassAttribute2Value: "<%= PageLangs.Get("eform130_NumberOfPeople","外訓(費用分攤人於個人)") %>",
                MaxNumberValue: "<%= PageLangs.Get("eform130_MaxNumber","核定學分數範圍超出上限！") %>",
                NoScoreValue: "<%= PageLangs.Get("eform130_NoClassTimeNumber","核定學分數為必填！") %>",  
                NoQuitScriptValue: "<%= PageLangs.Get("eform130_NoQuitScript","離職扣款說明為必填！") %>",

                       
             NoClassDateValue: "<%= PageLangs.Get("eform130_NoClassDate","上課日期為必填！") %>",
             DateLateValue: "<%= PageLangs.Get("eform130_DateLate","上課開始日期晚於結束日期！") %>",
             NoTotalEmpnoValue: "<%= PageLangs.Get("eform130_NoTotalEmpno","請選擇受訓學員名單！") %>",
             EmpnoExistsValue: "<%= PageLangs.Get("eform130_EmpnoExists","該受訓人員已存在！") %>",
             NumberOfPeopleValue: "<%= PageLangs.Get("eform130_NumberOfPeople","人") %>",
             NoTeacherValue: "<%= PageLangs.Get("eform130_NoTeacher","講師姓名為必填！") %>",
             NoUnitValue: "<%= PageLangs.Get("eform130_NoUnit","主辦單位為必填！") %>",
             NoAreaValue: "<%= PageLangs.Get("eform130_NoArea","訓練地點為必填！") %>",
             NoAreaDescValue: "<%= PageLangs.Get("eform130_NoAreaDesc","訓練地點說明為必填！") %>",
             NoClassAmtValue: "<%= PageLangs.Get("eform130_NoClassAmt","實際訓練總費用為必填！") %>",

            
             NoClassTimeNumberValue: "<%= PageLangs.Get("eform130_NoClassTimeNumber","實際訓練時數為必填！") %>",
            
         };
        </script>
    </form>
</body>
</html>
