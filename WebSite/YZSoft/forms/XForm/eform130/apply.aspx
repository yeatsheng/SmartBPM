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
        var masterTable = "FRM130";
        var d1Table = "FRM130_D1";
        var srv = new FRM130Service(_dbSrv);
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
        lblTo.Text= lblTo2.Text= PageLangs.Get("eform130_To", "至");
        lblcocodeTitle.InnerText=PageLangs.Get("eform130_Cocode", "公司別");
        lblempnoTitle.InnerText=PageLangs.Get("eform130_Empno", "員工編號");
        lblempnamecTitle.InnerText=PageLangs.Get("eform130_Empname", "員工姓名");
        lbldeptnoTitle.InnerText=PageLangs.Get("eform130_Deptno", "部門編號");
        lbldeptabbvTitle.InnerText=PageLangs.Get("eform130_Deptname", "部門名稱");

        btnAdd.InnerText=PageLangs.Get("eform130_D1AddItem", "新增");
        lblEmpnoNote.InnerText = PageLangs.Get("eform130_TrainListNote", "可直接輸入員工編號或中英文姓名，並選擇使用人員");

        lblDeferNote.InnerText = PageLangs.Get("eform130_Note", "注意事項：");
        lblDeferNote1.InnerText = PageLangs.Get("eform130_DeferNote1", "1.此表單適用於專案類集體受訓申請用，由部門窗口或人資承辦人統一發起。");
        lblDeferNote2.InnerText = PageLangs.Get("eform130_DeferNote2", "2.外訓分攤費用登錄至個人年度教育訓練累計補助金額。");
        lblDeferNote3.InnerText = PageLangs.Get("eform130_DeferNote3", "3.依據教育訓練程序書之規定： ");
        lblDeferNote3_1.InnerText = PageLangs.Get("eform130_DeferNote3_1", "(1)受訓後一年內自動離職者，無條件賠償訓練期間所有公司補助之訓練費用。");
        lblDeferNote3_2.InnerText = PageLangs.Get("eform130_DeferNote3_2", "(2)受訓後三年內自動離職者，無條件賠償訓練期間所有公司補助之訓練費用之二分之一。");
        lblDeferNote4.InnerText = PageLangs.Get("eform130_DeferNote4", "4.得依訓練總時數核定給予學習護照學分。");
        lblDeferNote5.InnerText = PageLangs.Get("eform130_DeferNote5", "5.得視需要另行簽訂【工作契約】。");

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

        tableD1.SetGridAttr(d1Table);
        lblTrainCocode.XDataBind = lblTrainCocode.GetBPMBindingString(d1Table);
        lblTrainEmpno.XDataBind = lblTrainEmpno.GetBPMBindingString(d1Table);
        lblTrainEmpname.XDataBind = lblTrainEmpname.GetBPMBindingString(d1Table);
        lblTrainDeptno.XDataBind = lblTrainDeptno.GetBPMBindingString(d1Table);
        lblTrainDeptname.XDataBind = lblTrainDeptname.GetBPMBindingString(d1Table);
        lblTrainAmt.XDataBind = lblTrainAmt.GetBPMBindingString(d1Table);

        hidCalClassAmt.Express = string.Format("javascript('ClassAmtChange',{0})", txtClassAmt.XDataBind);
        hidClassTime.Express = string.Format("javascript('ClassTimeChange',{0})", txtClassTime.XDataBind);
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
    private void UserBind(FRM130Service srv)
    {
        atcUserTemp.DataSource = srv.GetUser();
        atcUserTemp.DataBind();
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/Numeral.js"></script>
    <script src="../../scripts/eForm/eform130.min.js?20250523001"></script>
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
                            <span class="font-red">*</span>
                             <label id="lblClassEmpnoTitle" runat="server"/> 
                        
                        </div>
                        <div class="col-10 ContentB BrText">
                            <div class="w100-btn">                              
                                <cc1:AutoComplete ID="atcUserTemp" runat="server" class="yz-xform-field-wrap" ValueField="empno" TextField="empnamec" SearchField="empno,empnamec,empnamee" OnClientSelectedValueChanged="atcUserTempValueChange" >
                                     <Columns>
                                         <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Title="工號" Width="100px" />
                                         <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Title="中文姓名" Width="120px" />
                                         <cc1:AutoCompleteColumn BaseFieldName="empnamee" HorizontalAlign="Center" Title="英文姓名" Width="120px" />
                                     </Columns>
                                 </cc1:AutoComplete>
                                 <aspxform:XTextBox ID="hidcocode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                 <aspxform:XTextBox ID="hidempno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                 <aspxform:XTextBox ID="hidempnamec" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                 <aspxform:XTextBox ID="hiddeptno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                 <aspxform:XTextBox ID="hiddeptabbv" runat="server" HiddenInput="true"></aspxform:XTextBox>                                
                                &nbsp;
                                <button id="btnAdd" runat="server" type="button" class="btn btn-secondary" onclick="addD1Row()"></button>  
                            </div>
                            <p class="TableText font-red" runat="server" id="lblEmpnoNote"></p>
                            <br />
                            <div id="D1_UI" class="w-100">
                                 <table id="tableD1" runat="server" class="table table-bordered">
                                     <thead>
                                         <tr class="text-center table-secondary">
                                             <td style="display:none">
                
                                              </td>
                                              <td class="TBborder align-middle col-2" id="DelD1ItemTitle">
                 
                                                </td>
                                             <td class="TBborder align-middle col-2">
                                                 <label id="lblcocodeTitle" runat="server"/> 
                                                
                                             </td>
                                             <td class="TBborder align-middle col-2">
                                                 <label id="lblempnoTitle" runat="server"/> 
                                               
                                             </td>
                                             <td class="TBborder align-middle col-2">
                                                 <label id="lblempnamecTitle" runat="server"/> 
                                             
                                            </td>
                                              <td class="TBborder align-middle col-2">
                                                  <label id="lbldeptnoTitle" runat="server"/> 
                                                  
                                             </td>
                                              <td class="TBborder align-middle col-2">
                                                  <label id="lbldeptabbvTitle" runat="server"/> 
                                               
                                            </td>
                                              <td style="display:none">
                
                                              </td>
                                         </tr>
                                     </thead>
                                      <tbody>
                                         <tr id="rowD1" class="bg-white text-center">
                                             <td class="Tb-middle TBborder" style="display:none">                                               
                                                     <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%' ></aspxform:XGridLineNo>                                                
                                             </td>
                                              <td name="DelD1Item" class="align-middle TBborder col-2">
                                                 <a name="DelD1Link" onclick="delD1Row(this);" style="cursor: pointer;">
                                                 <img src="../../images/eform/trash.gif" style="border-width: 0px;">
                                                 </a>
           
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
                                               <td class="align-middle TBborder col-2" style="display:none">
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
            //TOPCO.lockRejectForm();
        });
            validateMsg = {
               NumberOfPeopleValue: "<%= PageLangs.Get("eform130_NumberOfPeople","人") %>",
                EmpnoExistsValue: "<%= PageLangs.Get("eform130_EmpnoExists","該受訓人員已存在！") %>",
                NanClassTimeNumberValue: "<%= PageLangs.Get("eform130_ClassTimeNanNumber","上課時數需為數字！") %>",
                NanNumberValue: "<%= PageLangs.Get("eform130_NanNumber","預計訓練費用需為數字！") %>",
                MaxNumberValue: "<%= PageLangs.Get("eform130_MaxNumber","預計訓練費金額超出上限！") %>",
                DateLateValue: "<%= PageLangs.Get("eform130_DateLate","上課開始日期不可晚於結束日期！") %>",
                TimeLateValue: "<%= PageLangs.Get("eform130_TimeLate","上課開始時間不可晚於結束時間！") %>",
                NoClassNameValue: "<%= PageLangs.Get("eform130_NoClassName","課程名稱為必填！") %>",
                NoUnitValue: "<%= PageLangs.Get("eform130_NoUnit","主辦單位為必填！") %>",
                NoAreaValue: "<%= PageLangs.Get("eform130_NoArea","受訓地點為必填！") %>",
                NoAreaDescValue: "<%= PageLangs.Get("eform130_NoAreaDesc","受訓地點說明為必填！") %>",
                NoClassDateValue: "<%= PageLangs.Get("eform130_NoClassDate","上課日期為必填！") %>",
                NoClassTimeValue: "<%= PageLangs.Get("eform130_NoClassTime","上課時間為必填！") %>",
                NoClassTimeNumberValue: "<%= PageLangs.Get("eform130_NoClassTimeNumber","上課時數為必填！") %>",
                NoTeacherValue: "<%= PageLangs.Get("eform130_NoTeacher","講師姓名為必填！") %>",
                NoTotalEmpnoValue: "<%= PageLangs.Get("eform130_NoTotalEmpno","請選擇受訓學員名單！") %>",
                NoClassAmtValue: "<%= PageLangs.Get("eform130_NoClassAmt","預計訓練總費用為必填！") %>",
            };
            $(document).ready(function () {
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
