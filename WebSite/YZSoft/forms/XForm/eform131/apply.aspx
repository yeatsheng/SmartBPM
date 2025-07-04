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
        var masterTable = "FRM131";
        var d1Table = "FRM131_D1";

        var srv = new FRM131Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform131_FormName", "集體教育訓練報告書");
        lblTableTitle.InnerText = PageLangs.Get("eform131_TableName", "教育訓練申請表");
        lblClassAttributeTitle.InnerText = PageLangs.Get("eform131_ClassAttribute", "訓練屬性");
        lblClassTypeTitle.InnerText = PageLangs.Get("eform131_ClassType", "訓練類別");
        lblClassNameTitle.InnerText = PageLangs.Get("eform131_ClassName", "課程名稱");
        lblClassDateTitle.InnerText = PageLangs.Get("eform131_ClassDate", "上課日期");
        lblClassEmpnoTitle.InnerText = PageLangs.Get("eform131_ClassEmpno", "實際受訓學員名單");
        lblTotalEmpnoTitle.InnerText = PageLangs.Get("eform131_TotalEmpno", "受訓總人數");
        lblTeacherTitle.InnerText = PageLangs.Get("eform131_Teacher", "講師姓名");
        lblUnitTitle.InnerText = PageLangs.Get("eform131_Unit", "主辦單位");
        lblAreaTitle.InnerText = PageLangs.Get("eform131_Area", "訓練地點");
        lblAreaDescTitle.InnerText = PageLangs.Get("eform131_AreaDesc", "訓練地點說明");
        lblClassAmtTitle.InnerText = PageLangs.Get("eform131_ClassAmt", "實際訓練總費用");
        lblSubsidyTitle.InnerText = PageLangs.Get("eform131_Subsidy", "預計每人訓練費用");
        lblClassTimeTitle.InnerText = PageLangs.Get("eform131_ClassNumber", "實際訓練時數");
        lblScoreTitle.InnerText = PageLangs.Get("eform131_Score", "核定學分數");
        lblQuitScriptTitle.InnerText = PageLangs.Get("eform131_QuitScript", "離職扣款說明");

        lblFormNote.InnerText= PageLangs.Get("eform131_TableDeferNote", "注意：請附加原集體教育訓練申請表，若無申請，請立即補申請");
        lblTo.Text= PageLangs.Get("eform131_To", "至");
        btnAdd.InnerText=PageLangs.Get("eform131_D1AddItem", "新增");
        lblEmpnoNote.InnerText = PageLangs.Get("eform131_TrainListNote", "可直接輸入員工編號或中英文姓名，並選擇使用人員");
        lblcocodeTitle.InnerText=PageLangs.Get("eform131_Cocode", "公司別");
        lblempnoTitle.InnerText=PageLangs.Get("eform131_Empno", "員工編號");
        lblempnamecTitle.InnerText=PageLangs.Get("eform131_Empname", "員工姓名");
        lbldeptnoTitle.InnerText=PageLangs.Get("eform131_Deptno", "部門編號");
        lbldeptabbvTitle.InnerText=PageLangs.Get("eform131_Deptname", "部門名稱");
        lblTrainAmtTitle.InnerText=PageLangs.Get("eform131_TrainAmt", "受訓金額");
        Area1Text.InnerText = PageLangs.Get("eform131_Area1", "國內");
        Area2Text.InnerText = PageLangs.Get("eform131_Area2", "國外");
        lblDeferNote.InnerText = PageLangs.Get("eform131_Note", "注意事項：");
        lblDeferNote1.InnerText = PageLangs.Get("eform131_DeferNote1", "1.請點選課程名稱，由系統自動帶出課程資訊。");
        lblDeferNote2.InnerText = PageLangs.Get("eform131_DeferNote2", "2.學分數由人資單位核定。");
        lblDeferNote3.InnerText = PageLangs.Get("eform131_DeferNote3", "3.請檢附課程簽到表、課程講義、課程成效評估(測驗、報告或作業，擇一)。");
        lblDeferNote4.InnerText = PageLangs.Get("eform131_DeferNote4", "4.外訓分攤費用登錄至個人每年度教育訓練累計補助金額。");
        lblDeferNote5.InnerText = PageLangs.Get("eform131_DeferNote5", "5.*號表示該同仁於申請書無列舉者。");

        ddlForm.XDataBind = ddlForm.GetBPMBindingString(masterTable);
        hidFormName.XDataBind = hidFormName.GetBPMBindingString(masterTable);
        hidFormUrl.XDataBind = hidFormUrl.GetBPMBindingString(masterTable);
        hidFormID.XDataBind = hidFormID.GetBPMBindingString(masterTable);
        //新增使用130發單日期
        hidFRM130ApplyDate.XDataBind = hidFRM130ApplyDate.GetBPMBindingString(masterTable);

        hidClassAttribute.XDataBind = hidClassAttribute.GetBPMBindingString(masterTable);
        hidClassType.XDataBind = hidClassType.GetBPMBindingString(masterTable);
        lblClassTypeDesc.XDataBind = lblClassTypeDesc.GetBPMBindingString(masterTable);
        lblClassName.XDataBind = lblClassName.GetBPMBindingString(masterTable);
        dtpSClassDate.XDataBind = dtpSClassDate.GetBPMBindingString(masterTable);
        dtpEClassDate.XDataBind = dtpEClassDate.GetBPMBindingString(masterTable);
        hidTotalEmpno.XDataBind = hidTotalEmpno.GetBPMBindingString(masterTable);
        txtTeacher.XDataBind = txtTeacher.GetBPMBindingString(masterTable);
        txtUnit.XDataBind = txtUnit.GetBPMBindingString(masterTable);
        hidArea.XDataBind = hidArea.GetBPMBindingString(masterTable);
        txtAreaDesc.XDataBind = txtAreaDesc.GetBPMBindingString(masterTable);
        txtClassAmt.XDataBind = txtClassAmt.GetBPMBindingString(masterTable);
        hidCalClassAmt.XDataBind = hidCalClassAmt.GetBPMBindingString(masterTable);
        lblSubsidy.XDataBind = lblSubsidy.GetBPMBindingString(masterTable);
        txtClassTime.XDataBind = txtClassTime.GetBPMBindingString(masterTable);
        lblScore.XDataBind = lblScore.GetBPMBindingString(masterTable);
        txtQuitScript.XDataBind = txtQuitScript.GetBPMBindingString(masterTable);
        hidTempClassTime.XDataBind = hidTempClassTime.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        lblTrainCocode.XDataBind = lblTrainCocode.GetBPMBindingString(d1Table);
        lblTrainEmpno.XDataBind = lblTrainEmpno.GetBPMBindingString(d1Table);
        lblTrainEmpname.XDataBind = lblTrainEmpname.GetBPMBindingString(d1Table);
        lblTrainDeptno.XDataBind = lblTrainDeptno.GetBPMBindingString(d1Table);
        lblTrainDeptname.XDataBind = lblTrainDeptname.GetBPMBindingString(d1Table);
        lblTrainAmt.XDataBind = lblTrainAmt.GetBPMBindingString(d1Table);
       
        hidFormID.Express = string.Format("javascript('FormIDValueChange',{0})", ddlForm.XDataBind);
        hidFormName.Express = string.Format("javascript('FormNameValueChange',{0})", ddlForm.XDataBind);
        hidFormUrl.Express = string.Format("javascript('FormUrlValueChange',{0})", ddlForm.XDataBind);
        hidFRM130ApplyDate.Express = string.Format("javascript('FRM130ApplyDateValueChange',{0})", ddlForm.XDataBind);
        hidCalClassAmt.Express = string.Format("javascript('ClassAmtChange',{0})", txtClassAmt.XDataBind);
        //hidTempClassTime.Express = string.Format("javascript('ClassTimeChange',{0})", txtClassTime.XDataBind);
        hidTempClassTime.Express = string.Format("javascript('ClassTimeChange','{0}')", txtClassTime.XDataBind);

        FormBind(srv);
        UserBind(srv);
    }
    /// <summary>
    /// 受訓學員名單資料繫結
    /// </summary>
    private void UserBind(FRM131Service srv)
    {
        atcUserTemp.DataSource = srv.GetUser();
        atcUserTemp.DataBind();
    }
     /// <summary>
     /// 教育訓練申請表資料繫結
     /// </summary>
     private void FormBind(FRM131Service srv)
     {
        var formData = GetFormData<Form131Data>();
        var Form = new List<FRM131_Form>().AsEnumerable();
        var CocodeTemp = LoginUser.CoCode;
        var EmpNoTemp = LoginUser.UserID;
        if (formData != null)
        {
            CocodeTemp = formData.APP_EFORM_COMMON.Cocode;
            EmpNoTemp = formData.APP_EFORM_COMMON.ApplyEmpNo;
        }
        Form = srv.GetForm(CocodeTemp, EmpNoTemp);

        ddlForm.Items.Add(new ListItem(PageLangs.Get(string.Format("eform131_ddlItem"), "請選擇"), ""));
        ddlForm.Items.AddRange(Form.Select(item =>
        {
            var listItem = new ListItem(item.name.ToString(), item.value.ToString());
            listItem.Attributes.Add("FormName", item.FormName.ToString());
            listItem.Attributes.Add("FormUrl", item.FormUrl.ToString());
            listItem.Attributes.Add("FRM130ApplyDate",
            item.FRM130ApplyDate != null
                //? item.FRM130ApplyDate.Value.ToString("yyyy-MM-dd")
            ? item.FRM130ApplyDate.Value.ToString("yyyy-MM-dd HH:mm:ss.fff")    
            : ""
        );


            return listItem;
        })
        .ToArray());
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
    <script src="../../scripts/eForm/eform131.min.js?2025062300"></script>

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
                            <label id="lblTableTitle" runat="server"/> 
                        </div>
                        <div class="col-10 ContentB BrText">
                            <div class="w100-btn">
                                 <aspxform:XDropDownList ID="ddlForm" DataTextField="name" DataValueField="value" runat="server"></aspxform:XDropDownList> 
                                
                                <aspxform:XTextBox ID="hidFormID" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidFormName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidFRM130ApplyDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                
                                </div>
                           <p class="ListText font-red w-100" runat="server">                            
                                     <label id="lblFormNote" runat="server" style="margin-left: 14px;"/>                        
                            </p>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblClassAttributeTitle" runat="server"/> 
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XLabel ID="lblClassAttribute" runat="server"></aspxform:XLabel>  
                             <aspxform:XTextBox ID="hidClassAttribute" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblClassTypeTitle" runat="server"/> 
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XLabel ID="lblClassTypeDesc" runat="server"></aspxform:XLabel> 
                             <aspxform:XTextBox ID="hidClassType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>               
                     <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <label id="lblClassNameTitle" runat="server"/>  
       
                         </div>
                         <div class="col-10 ContentA AlignL">
                           <aspxform:XLabel ID="lblClassName" runat="server"></aspxform:XLabel>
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
                             <label id="lblClassEmpnoTitle" runat="server" />

                         </div>
                         <div class="col-10 ContentB BrText">
                             <div class="w100-btn">
                                 <cc1:AutoComplete ID="atcUserTemp" runat="server" class="yz-xform-field-wrap" ValueField="empno" TextField="empnamec" SearchField="empno,empnamec,empnamee" OnClientSelectedValueChanged="atcUserTempValueChange">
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
                             <div id="D1_UI" class="w-100" style="display: none">
                                 <table id="tableD1" runat="server" class="table table-bordered">
                                     <thead>
                                         <tr class="text-center table-secondary">
                                             <td style="display: none"></td>
                                             <td class="TBborder align-middle" id="DelD1ItemTitle"></td>
                                             <td class="TBborder align-middle" style="width:14.2%">
                                                 <label id="lblcocodeTitle" runat="server" />

                                             </td>
                                             <td class="TBborder align-middle" style="width:14.2%">
                                                 <label id="lblempnoTitle" runat="server" />

                                             </td>
                                             <td class="TBborder align-middle" style="width:14.2%">
                                                 <label id="lblempnamecTitle" runat="server" />

                                             </td>
                                             <td class="TBborder align-middle" style="width:14.2%">
                                                 <label id="lbldeptnoTitle" runat="server" />

                                             </td>
                                             <td class="TBborder align-middle" style="width:14.2%">
                                                 <label id="lbldeptabbvTitle" runat="server" />

                                             </td>
                                              <td class="TBborder align-middle" style="width:14.2%">
                                                 <label id="lblTrainAmtTitle" runat="server" />

                                             </td>

                                         </tr>
                                     </thead>
                                     <tbody>
                                         <tr id="rowD1" class="bg-white text-center">
                                             <td class="Tb-middle TBborder" style="display: none">
                                                 <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                             </td>
                                             <td name="DelD1Item" class="align-middle TBborder">
                                                 <a name="DelD1Link" onclick="delD1Row(this);" style="cursor: pointer;">
                                                     <img src="../../images/eform/trash.gif" style="border-width: 0px;">
                                                 </a>

                                             </td>
                                             <td class="align-middle TBborder" style="width:14.2%">
                                                 <aspxform:XLabel ID="lblTrainCocode" name="lblTrainCocode" runat="server"></aspxform:XLabel>
                                             </td>
                                             <td class="align-middle TBborder" style="width:14.2%">
                                                 <aspxform:XLabel ID="lblTrainEmpno" name="lblTrainEmpno" runat="server"></aspxform:XLabel>
                                             </td>
                                             <td class="align-middle TBborder" style="width:14.2%">
                                                 <aspxform:XLabel ID="lblTrainEmpname" name="lblTrainEmpname" runat="server"></aspxform:XLabel>
                                             </td>
                                             <td class="align-middle TBborder" style="width:14.2%">
                                                 <aspxform:XLabel ID="lblTrainDeptno" name="lblTrainDeptno" runat="server"></aspxform:XLabel>
                                             </td>
                                             <td class="align-middle TBborder" style="width:14.2%">
                                                 <aspxform:XLabel ID="lblTrainDeptname" name="lblTrainDeptname" runat="server"></aspxform:XLabel>
                                             </td>
                                              <td class="align-middle TBborder" style="width:14.2%">
                                                 <aspxform:XLabel ID="lblTrainAmt" name="lblTrainAmt" runat="server"></aspxform:XLabel>
                                             </td>

                                         </tr>


                                     </tbody>
                                 </table>

                             </div>
                              <div class="w-100" style="display: none">
                                  <table id="tableTemp" runat="server" class="table table-bordered">
                                     
                                      <tbody>
                                          <tr class="bg-white text-center">                                                                                          
                                              <td class="align-middle TBborder col-2">
                                                   <label name="lblTrainCocodeTemp" runat="server"/>                                                  
                                              </td>
                                              <td class="align-middle TBborder col-2">
                                                  <label name="lblTrainEmpnoTemp" runat="server"/>                                                  
                                              </td>
                                              <td class="align-middle TBborder col-2">
                                                   <label name="lblTrainEmpnameTemp" runat="server"/>                                                  
                                              </td>
                                              <td class="align-middle TBborder col-2">
                                                   <label name="lblTrainDeptnoTemp" runat="server"/> 
                                              </td>
                                              <td class="align-middle TBborder col-2">
                                                   <label name="lblTrainDeptnameTemp" runat="server"/>                                                 
                                              </td>
                                               <td class="align-middle TBborder col-2">
                                                  <label name="lblTrainAmtTemp" runat="server"/>                                                 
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
                                 <label id="lblTeacherTitle" runat="server"/> 
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtTeacher" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                        </div>
                       <div class="col-2 Title bg-gray">
                                 <span class="font-red">*</span>
                                 <label id="lblUnitTitle" runat="server"/>    
                             </div>
                             <div class="col-4 ContentA AlignL">
                                 <aspxform:XTextBox ID="txtUnit" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                             </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <label id="lblAreaTitle" runat="server" />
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
                            <label id="lblAreaDescTitle" runat="server" />
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtAreaDesc" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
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

                     <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                              <span class="font-red">*</span>
                              <label id="lblClassTimeTitle" runat="server"/>                          
                         </div>
                         <div class="col-4 ContentA AlignL">
                              <aspxform:XTextBox ID="txtClassTime" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                             <aspxform:XTextBox ID="hidTempClassTime" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                         </div>
                         <div class="col-2 Title bg-gray">
                              <label id="lblScoreTitle" runat="server"/>                            
                         </div>
                         <div class="col-4 ContentB">
                             <aspxform:XLabel ID="lblScore" runat="server"></aspxform:XLabel>
                         </div>
                     </div>
                    <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                            <label id="lblQuitScriptTitle" runat="server" />
                         </div>
                       
                         <div class="col-10 ContentA AlignL">
                             <aspxform:XTextBox ID="txtQuitScript" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
                         </div>
                         
                    </div>



                    <div class="mt-4">
                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                   <%-- <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>--%>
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
                NoTableValue: "<%= PageLangs.Get("eform131_NoTable","教育訓練申請表為必填！") %>",
                ClassAttribute1Value: "<%= PageLangs.Get("eform131_ClassAttribute1","內訓") %>",
                ClassAttribute2Value: "<%= PageLangs.Get("eform131_ClassAttribute2","外訓(費用分攤人於個人)") %>",
                NoClassDateValue: "<%= PageLangs.Get("eform131_NoClassDate","上課日期為必填！") %>",
                DateLateValue: "<%= PageLangs.Get("eform131_DateLate","上課開始日期不可晚於結束日期！") %>",
                NoTotalEmpnoValue: "<%= PageLangs.Get("eform131_NoTotalEmpno","請選擇受訓學員名單！") %>",
                EmpnoExistsValue: "<%= PageLangs.Get("eform131_EmpnoExists","該受訓人員已存在！") %>",
                NumberOfPeopleValue: "<%= PageLangs.Get("eform131_NumberOfPeople","人") %>",
                NoTeacherValue: "<%= PageLangs.Get("eform131_NoTeacher","講師姓名為必填！") %>",
                NoUnitValue: "<%= PageLangs.Get("eform131_NoUnit","主辦單位為必填！") %>",
                NoAreaValue: "<%= PageLangs.Get("eform131_NoArea","訓練地點為必填！") %>",
                NoAreaDescValue: "<%= PageLangs.Get("eform131_NoAreaDesc","訓練地點說明為必填！") %>",
                NanClassTimeNumberValue: "<%= PageLangs.Get("eform131_ClassTimeNanNumber","實際訓練時數需為數字！") %>",
                NoClassAmtValue: "<%= PageLangs.Get("eform131_NoClassAmt","實際訓練總費用為必填！") %>",
                NanNumberValue: "<%= PageLangs.Get("eform131_ClassAmtNanNumber","實際訓練總費用需為數字！") %>",
                MaxNumberValue: "<%= PageLangs.Get("eform131_ClassAmtMaxNumber","實際訓練總費用金額超出上限！") %>",
                NoClassTimeNumberValue: "<%= PageLangs.Get("eform131_NoClassTimeNumber","實際訓練時數為必填！") %>",
                NoQuitScriptValue: "<%= PageLangs.Get("eform131_NoQuitScript","離職扣款說明為必填！") %>", 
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
