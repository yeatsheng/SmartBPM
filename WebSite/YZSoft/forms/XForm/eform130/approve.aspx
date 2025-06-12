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
        var masterTable = "FRM130";
        var d1Table = "FRM130_D1";
        var formData = GetFormData<Form130Data>();
        var srv = new FRM130Service(_dbSrv);
        var BPstation=GetBPstation();
        uceFormHeader.FormName = PageLangs.Get("eform130_FormName", "集體教育訓練申請表");
        Area1Text.InnerText = PageLangs.Get("eform130_Area1", "國內");
        Area2Text.InnerText = PageLangs.Get("eform130_Area2", "國外");
        lblClassNameTitle.InnerText = PageLangs.Get("eform130_ClassName", "課程名稱");
        lblUnitTitle.InnerText = PageLangs.Get("eform130_Unit", "主辦單位");
        lblAreaTitle.InnerText = PageLangs.Get("eform130_Area", "受訓地點");
        lblAreaDescTitle.InnerText = PageLangs.Get("eform130_AreaDesc", "受訓地點說明");
        lblClassDateTitle.InnerText = PageLangs.Get("eform130_ClassDate", "上課日期");
        lblClassTimeTitle.InnerText = PageLangs.Get("eform130_ClassTime", "上課時間");
        lblClassTimeNumberTitle.InnerText = PageLangs.Get("eform130_ClassNumber", "上課時數");
        lblTeacherTitle.InnerText = PageLangs.Get("eform130_Teacher", "講師姓名");
        lblClassEmpnoTitle.InnerText = PageLangs.Get("eform130_TrainList", "受訓學員名單");
        lblTotalEmpnoTitle.InnerText = PageLangs.Get("eform130_TotalEmpno", "受訓總人數");
        lblClassAmtTitle.InnerText = PageLangs.Get("eform130_ClassAmt", "預計訓練總費用");
        lblSubsidyTitle.InnerText = PageLangs.Get("eform130_Subsidy", "預計每人訓練費用");
        lblcocodeTitle.InnerText=PageLangs.Get("eform130_Cocode", "公司別");
        lblempnoTitle.InnerText=PageLangs.Get("eform130_Empno", "員工編號");
        lblempnamecTitle.InnerText=PageLangs.Get("eform130_Empname", "員工姓名");
        lbldeptnoTitle.InnerText=PageLangs.Get("eform130_Deptno", "部門編號");
        lbldeptabbvTitle.InnerText=PageLangs.Get("eform130_Deptname", "部門名稱");
        lblTo.Text= lblTo2.Text= PageLangs.Get("eform130_To", "至");

        lblTrainAmtTitle.InnerText=PageLangs.Get("eform130_Amt", "受訓金額");
        ClassAttribute1Text.InnerText = PageLangs.Get("eform130_ClassAttribute0", "內訓");
        ClassAttribute2Text.InnerText = PageLangs.Get("eform130_ClassAttribute1", "外訓(費用分攤人於個人)");
        lblClassAttributeTitle.InnerText = PageLangs.Get("eform130_ClassAttribute", "訓練屬性");
        lblClassTypeTitle.InnerText = PageLangs.Get("eform130_ClassType", "訓練類別");
        lblQuitScriptTitle.InnerText = PageLangs.Get("eform130_QuitScript", "離職扣款說明");

        lblDeferNote.InnerText = PageLangs.Get("eform130_Note", "注意事項：");
        lblDeferNote1.InnerText = PageLangs.Get("eform130_DeferNote1", "1.此表單適用於專案類集體受訓申請用，由部門窗口或人資承辦人統一發起。");
        lblDeferNote2.InnerText = PageLangs.Get("eform130_DeferNote2", "2.外訓分攤費用登錄至個人年度教育訓練累計補助金額。");
        lblDeferNote3.InnerText = PageLangs.Get("eform130_DeferNote3", "3.依據教育訓練程序書之規定： ");
        lblDeferNote3_1.InnerText = PageLangs.Get("eform130_DeferNote3_1", "(1)受訓後一年內自動離職者，無條件賠償訓練期間所有公司補助之訓練費用。");
        lblDeferNote3_2.InnerText = PageLangs.Get("eform130_DeferNote3_2", "(2)受訓後三年內自動離職者，無條件賠償訓練期間所有公司補助之訓練費用之二分之一。");
        lblDeferNote4.InnerText = PageLangs.Get("eform130_DeferNote4", "4.得依訓練總時數核定給予學習護照學分。");
        lblDeferNote5.InnerText = PageLangs.Get("eform130_DeferNote5", "5.得視需要另行簽訂【工作契約】。");

        uctClassName.XDataBind = uctClassName.GetBPMBindingString(masterTable);
        uctUnit.XDataBind = uctUnit.GetBPMBindingString(masterTable);
        hidArea.XDataBind = hidArea.GetBPMBindingString(masterTable);
        uctAreaDesc.XDataBind = uctAreaDesc.GetBPMBindingString(masterTable);
        lblSClassDate.XDataBind = lblSClassDate.GetBPMBindingString(masterTable);
        lblEClassDate.XDataBind = lblEClassDate.GetBPMBindingString(masterTable);
        lblSClassTime.XDataBind = lblSClassTime.GetBPMBindingString(masterTable);
        lblEClassTime.XDataBind = lblEClassTime.GetBPMBindingString(masterTable);
        lblClassTime.XDataBind = lblClassTime.GetBPMBindingString(masterTable);
        lblTeacher.XDataBind = lblTeacher.GetBPMBindingString(masterTable);
        hidTotalEmpno.XDataBind = hidTotalEmpno.GetBPMBindingString(masterTable);
        lblClassAmt.XDataBind = lblClassAmt.GetBPMBindingString(masterTable);
        lblSubsidy.XDataBind = lblSubsidy.GetBPMBindingString(masterTable);
        hidClassAttribute.XDataBind = hidClassAttribute.GetBPMBindingString(masterTable);
        ddlClassType.XDataBind = ddlClassType.GetBPMBindingString(masterTable);
        hidClassType.XDataBind = hidClassType.GetBPMBindingString(masterTable);
        hidClassTypeDesc.XDataBind = hidClassTypeDesc.GetBPMBindingString(masterTable);
         uctQuitScript.XDataBind = uctQuitScript.GetBPMBindingString(masterTable);
        txtQuitScript.XDataBind = txtQuitScript.GetBPMBindingString(masterTable);
        if (BPstation!="G")
            {
                lblClassTypeDesc.XDataBind = lblClassTypeDesc.GetBPMBindingString(masterTable);
               
            }
        tableD1.SetGridAttr(d1Table);
        lblTrainCocode.XDataBind = lblTrainCocode.GetBPMBindingString(d1Table);
        lblTrainEmpno.XDataBind = lblTrainEmpno.GetBPMBindingString(d1Table);
        lblTrainEmpname.XDataBind = lblTrainEmpname.GetBPMBindingString(d1Table);
        lblTrainDeptno.XDataBind = lblTrainDeptno.GetBPMBindingString(d1Table);
        lblTrainDeptname.XDataBind = lblTrainDeptname.GetBPMBindingString(d1Table);
        lblTrainAmt.XDataBind = lblTrainAmt.GetBPMBindingString(d1Table);

        ddlClassType.Items.Add(new ListItem("", ""));
        ddlClassType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform130_Short"), "一般短期外訓"), "1"));
        ddlClassType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform130_Abroad"), "出國受訓"), "2"));
        ddlClassType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform130_Long"), "長期進修"), "3"));
        ddlClassType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform130_Project"), "專案培訓"), "4"));
        ddlClassType.Items.Add(new ListItem(PageLangs.Get(string.Format("eform130_Other"), "其他"), "5"));

        hidClassType.Express = string.Format("javascript('ClassTypeChange',{0})", ddlClassType.XDataBind);

        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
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
    <script src="../../scripts/eForm/eform130.min.js?20150118"></script>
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
                            <label id="lblClassNameTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentA AlignL">
                             <uc3:ucHtmlText ID="uctClassName" runat="server" />                                                    
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblUnitTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentA AlignL">
                             <uc3:ucHtmlText ID="uctUnit" runat="server" />                         
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblAreaTitle" runat="server" />

                        </div>
                        <div class="col-4 ContentB align-items-center">
                            <div class="col-12 tr-box">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" runat="server" type="radio" name="rdoArea" id="rdoArea1" disabled >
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
                             <uc3:ucHtmlText ID="uctAreaDesc" runat="server" />                           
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
                            <label id="lblClassTimeTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB align-middle">
                           
                            <aspxform:XLabel ID="lblSClassTime" runat="server"></aspxform:XLabel>
                          
                            <aspxform:XLabel ID="lblTo2" runat="server"></aspxform:XLabel>
                           
                            <aspxform:XLabel ID="lblEClassTime" runat="server">：</aspxform:XLabel>
                          

                  
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblClassTimeNumberTitle" runat="server" />

                        </div>
                        <div class="col-4 ContentA AlignL">
                              <aspxform:XLabel ID="lblClassTime" runat="server">：</aspxform:XLabel>
                          
                        </div>
                        <div class="col-2 Title bg-gray">
                            <label id="lblTeacherTitle" runat="server" />


                        </div>
                        <div class="col-4 ContentA AlignL">
                             <aspxform:XLabel ID="lblTeacher" runat="server">：</aspxform:XLabel>
                           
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
                                           
                                            <td class="TBborder align-middle col-2">
                                                <label id="lblcocodeTitle" runat="server" />

                                            </td>
                                            <td class="TBborder align-middle col-2">
                                                <label id="lblempnoTitle" runat="server" />

                                            </td>
                                            <td class="TBborder align-middle col-2">
                                                <label id="lblempnamecTitle" runat="server" />

                                            </td>
                                            <td class="TBborder align-middle col-2">
                                                <label id="lbldeptnoTitle" runat="server" />

                                            </td>
                                            <td class="TBborder align-middle col-2">
                                                <label id="lbldeptabbvTitle" runat="server" />

                                            </td>
                                             <td class="TBborder align-middle col-2">
                                                 <label id="lblTrainAmtTitle" runat="server" />

                                             </td>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr id="rowD1" class="bg-white text-center">
                                            <td class="Tb-middle TBborder" style="display: none">
                                                <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                            </td>
                                          
                                            <td class="align-middle TBborder col-2">
                                                <aspxform:XLabel ID="lblTrainCocode" name="lblTrainCocode" runat="server"></aspxform:XLabel>
                                            </td>
                                            <td class="align-middle TBborder col-2">
                                                <aspxform:XLabel ID="lblTrainEmpno" name="lblTrainEmpno" runat="server"></aspxform:XLabel>
                                            </td>
                                            <td class="align-middle TBborder col-2">
                                                <aspxform:XLabel ID="lblTrainEmpname" name="lblTrainEmpname" runat="server"></aspxform:XLabel>
                                            </td>
                                            <td class="align-middle TBborder col-2">
                                                <aspxform:XLabel ID="lblTrainDeptno" name="lblTrainDeptno" runat="server"></aspxform:XLabel>
                                            </td>
                                            <td class="align-middle TBborder col-2">
                                                <aspxform:XLabel ID="lblTrainDeptname" name="lblTrainDeptname" runat="server"></aspxform:XLabel>
                                            </td>
                                             <td class="align-middle TBborder col-2">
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



                    <div class="row TBborder" name="CaseH_After">
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <label id="lblClassAttributeTitle" runat="server" />

                        </div>
                        <div class="col-10 ContentB align-items-center">
                            <div class="col-12 tr-box">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" runat="server" type="radio" name="rdoClassAttribute" id="rdoClassAttribute1" disabled>
                                    <label class="form-check-label" runat="server" id="ClassAttribute1Text" for="rdoClassAttribute1"></label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" runat="server" type="radio" name="rdoClassAttribute" id="rdoClassAttribute2" disabled>
                                    <label class="form-check-label" runat="server" id="ClassAttribute2Text" for="rdoClassAttribute2"></label>
                                </div>
                            </div>
                            
                            <aspxform:XTextBox ID="hidClassAttribute" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>

                        </div>
                    </div>
                     <div class="row TBborder" name="CaseH_After">
                          <div class="col-2 Title bg-gray">
                              <span class="font-red">*</span>
                               <label id="lblClassTypeTitle" runat="server" />
                          </div>
                          <div name="CaseG" class="col-10 ContentA AlignL">
                           <aspxform:XDropDownList ID="ddlClassType" runat="server"  CssClass="w-50"></aspxform:XDropDownList>  
                          &ensp;
                           <aspxform:XTextBox ID="hidClassTypeDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-50 d-none"></aspxform:XTextBox>
                          </div>
                          <div name="CaseOther" class="col-10 ContentA AlignL d-none" >
                               <aspxform:XLabel ID="lblClassTypeDesc" runat="server"></aspxform:XLabel>  
                         </div>
                      </div>
                      <div class="row TBborder" name="CaseH_After">
                         <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <label id="lblQuitScriptTitle" runat="server" />
                         </div>
                             <div name="CaseOther" class="col-10 ContentA AlignL d-none" >
                              <uc3:ucHtmlText ID="uctQuitScript" runat="server" />   
                        </div>
                         <div name="CaseG" class="col-10 ContentA AlignL">
                             <aspxform:XTextBox ID="txtQuitScript" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
                         </div>
                         
                    </div>

                    <aspxform:XTextBox ID="hidClassType" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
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
            if (data.success === false) return false;
            if (agent.StepName.split('-')[0] === 'FINISH') {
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
            NumberOfPeopleValue: "<%= PageLangs.Get("eform130_NumberOfPeople","人") %>",
            FreeValue: "<%= PageLangs.Get("eform130_FreeValue","無申請費用。") %>",
            Pay100PValue: "<%= PageLangs.Get("eform130_Pay100P","內離職，扣回輔助款100%") %>",
            Pay50PValue: "<%= PageLangs.Get("eform130_Pay50P","內離職，扣回輔助款50%") %>",
            NoClassAttributeValue: "<%= PageLangs.Get("eform130_NoClassAttribute","訓練屬性為必填！") %>",
            NoClassTypeValue: "<%= PageLangs.Get("eform130_NoClassType","訓練類別為必填！") %>",
            NoQuitScriptValue: "<%= PageLangs.Get("eform130_NoQuitScript","離職扣款說明為必填！") %>",
            TReminders: "<%= PageLangs.Get("eform130_TReminders","若屬國外受訓需請受訓者填寫切結書－訓練，完成後才能歸檔，謝謝。") %>",
            Reminders: "<%= PageLangs.Get("eform130_Reminders","若屬國外受訓需請受訓者填寫切結書－訓練；若屬長期進修，需請受訓者填寫工作契約，完成後才能歸檔，謝謝。") %>",
            };

        </script>
    </form>
</body>
</html>
