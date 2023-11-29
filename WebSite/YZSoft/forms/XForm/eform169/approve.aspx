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
        var masterTable = "FRM169";
        var d1Table = "FRM169_D1";
        var srv = new FRM169Service(_dbSrv);
        var BPstation=GetBPstation();
        uceFormHeader.FormName = PageLangs.Get("eform169_FormName", "矯正/預防措施要求單");
        lblDateTitle.InnerText = PageLangs.Get("eform169_date", "日期");
        lblPlaceTitle.InnerText = PageLangs.Get("eform169_Place", "地點");
        lblAuditTitle.InnerText = PageLangs.Get("eform169_Auditedpersonnel", "受稽核單位/人員");
        lblAccompanyTitle.InnerText = PageLangs.Get("eform169_Accompanying_personnel", "陪稽人員");
        lblSHAdminTitle.InnerText = PageLangs.Get("eform169_SHAdmin", "管理代表");
        lblClauseTitle.InnerText = PageLangs.Get("eform169_Provisions_System", "條文/系統");
        lblContentTitle.InnerText = PageLangs.Get("eform169_File_number_content", "文件編號內容");
        lblFaultMemoTitle.InnerText = PageLangs.Get("eform169_Condition_description", "狀況說明");

        lblFaultReasonTitle.InnerText = PageLangs.Get("eform169_CauseAnalysis", "原因分析");
        lblCorrectiveTitle.InnerText = PageLangs.Get("eform169_Corrective_measures", "矯正措施");
        lblPreventTitle.InnerText = PageLangs.Get("eform169_Precaution", "預防措施");
        lblDueDateTitle.InnerText = PageLangs.Get("eform169_Estimated_completion_date", "預計完成日期");
        lblNote1.InnerText = PageLangs.Get("eform169_Precautions", "注意事項：");
        lblNote2.InnerText = PageLangs.Get("eform169_Note1", "1.受理人若有任何問題可尋求陪稽人員協助。");
        lblImproveMemoTitle.InnerText = PageLangs.Get("eform169_Improve_status_tracking", "改善狀況追蹤");
        lblTrackConfirmTitle.InnerText = PageLangs.Get("eform169_Tracking_confirmation", "追蹤確認");
        lblCloseCaseTitle.InnerText = PageLangs.Get("eform169_CloseCase", "是否結案");
        lbltxtFaultMemoNote1.Text=lbltxtFaultMemoNote2.Text=lbltxtFaultMemoNote3.Text=PageLangs.Get("eform169_FaultMemoNote", "若欄位不足可以附件方式說明");



        lblAuditDate.XDataBind = lblAuditDate.GetBPMBindingString(masterTable);
        lblAuditPlace.XDataBind = lblAuditPlace.GetBPMBindingString(masterTable);
        lblAuditDeptName.XDataBind = lblAuditDeptName.GetBPMBindingString(masterTable);
        lblAuditEmpName.XDataBind = lblAuditEmpName.GetBPMBindingString(masterTable);
        lblAccompanyName.XDataBind = lblAccompanyName.GetBPMBindingString(masterTable);
        uctFaultMemo.XDataBind = uctFaultMemo.GetBPMBindingString(masterTable);

        hidAuditCoCode.XDataBind = hidAuditCoCode.GetBPMBindingString(masterTable);
        hidAuditDeptno.XDataBind = hidAuditDeptno.GetBPMBindingString(masterTable);
        hidAuditEmpno.XDataBind = hidAuditEmpno.GetBPMBindingString(masterTable);

        uctFaultReason.XDataBind = uctFaultReason.GetBPMBindingString(masterTable);
        txtFaultReason.XDataBind = txtFaultReason.GetBPMBindingString(masterTable);
        uctCorrective.XDataBind = uctCorrective.GetBPMBindingString(masterTable);
        txtCorrective.XDataBind = txtCorrective.GetBPMBindingString(masterTable);
        uctPrevent.XDataBind = uctPrevent.GetBPMBindingString(masterTable);
        txtPrevent.XDataBind = txtPrevent.GetBPMBindingString(masterTable);
        lblDueDate.XDataBind = lblDueDate.GetBPMBindingString(masterTable);
        dtpDueDate.XDataBind = dtpDueDate.GetBPMBindingString(masterTable);

        uctImproveMemo.XDataBind = uctImproveMemo.GetBPMBindingString(masterTable);
        txtImproveMemo.XDataBind = txtImproveMemo.GetBPMBindingString(masterTable);
        

        ddlTrackConfirm.Items.Add(new ListItem(PageLangs.Get(string.Format("eform169_ddlItem"), "請選擇…"), ""));
        ddlTrackConfirm.Items.Add(new ListItem(PageLangs.Get(string.Format("eform169_ddlTrackConfirm1"), "改善完成"), "1"));
        ddlTrackConfirm.Items.Add(new ListItem(PageLangs.Get(string.Format("eform169_ddlTrackConfirm2"), "持續追蹤"), "2"));
        ddlTrackConfirm.Items.Add(new ListItem(PageLangs.Get(string.Format("eform169_ddlTrackConfirm3"), "列入管理方案"), "3"));
        ddlTrackConfirm.Items.Add(new ListItem(PageLangs.Get(string.Format("eform169_ddlTrackConfirm4"), "其他"), "4"));
        ddlTrackConfirm.XDataBind = ddlTrackConfirm.GetBPMBindingString(masterTable);
        txtTrackConfirmName.XDataBind = txtTrackConfirmName.GetBPMBindingString(masterTable);//選項名稱
        txtTrackConfirmName.Express = string.Format("javascript('TrackConfirmValueChange',{0})", ddlTrackConfirm.XDataBind);


        ddlCloseCase.Items.Add(new ListItem(PageLangs.Get(string.Format("eform169_ddlItem"), "請選擇…"), ""));
        ddlCloseCase.Items.Add(new ListItem(PageLangs.Get(string.Format("eform169_ddlCloseCase1"), "結案"), "1"));
        ddlCloseCase.Items.Add(new ListItem(PageLangs.Get(string.Format("eform169_ddlCloseCase2"), "不結案"), "2"));
        ddlCloseCase.XDataBind = ddlCloseCase.GetBPMBindingString(masterTable);
        hidCloseCaseName.XDataBind = hidCloseCaseName.GetBPMBindingString(masterTable);
        hidCloseCaseName.Express = string.Format("javascript('CloseCaseValueChange',{0})", ddlCloseCase.XDataBind);
        lblClose2CaseName.XDataBind = lblClose2CaseName.GetBPMBindingString(masterTable);


        tableD1.SetGridAttr(d1Table);
        lblClauseName.XDataBind = lblClauseName.GetBPMBindingString(d1Table);
        hidBpRoleID.XDataBind = hidBpRoleID.GetBPMBindingString(d1Table);
        uctContent.XDataBind = uctContent.GetBPMBindingString(d1Table);
        if(BPstation.Equals("B"))
            {
            atcSHAdmin.XDataBindText = atcSHAdmin.GetBPMBindingString(tableName: masterTable, colName: "SHAdminName");
            atcSHAdmin.XDataBindValue = atcSHAdmin.GetBPMBindingString(tableName: masterTable, colName: "SHAdmin");
            }
        else
            {
              lblSHAdminName.XDataBind = lblSHAdminName.GetBPMBindingString(masterTable);
            hidSHAdmin.XDataBind = hidSHAdmin.GetBPMBindingString(masterTable);
            }
        if (BPstation.Equals("C") ||BPstation.Equals("E"))
        {
            uceFormFileUpload.ReadOnly = false;
        }
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
        if (Request["tid"] != null && Request["pid"] != null)
        {
            hidBpStation.Value = BPstation;
        }
        else
        {
            hidBpStation.Value = "0";
        }
        Bind(srv);//資料綁定autoComplete
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM169Service srv)
    {
        atcSHAdmin.DataSource = srv.GetAccompany("A");
        atcSHAdmin.DataBind();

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
     <script src="../../scripts/eForm/eform169.js?20231122"></script>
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
                    <div class="mt-4">

                        <table class="table table-bordered ">
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">   
                                     <label  ID="lblDateTitle" runat="server"/>
                                   
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblAuditDate" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                     <label  ID="lblPlaceTitle" runat="server"/>
                                   
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                     <aspxform:XLabel ID="lblAuditPlace" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                     <label  ID="lblAuditTitle" runat="server"/>
                                   
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                   
                                    <aspxform:XLabel ID="lblAuditDeptName" runat="server"></aspxform:XLabel>  <aspxform:XLabel ID="lblAuditEmpName" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                     <label  ID="lblAccompanyTitle" runat="server"/>
                                    
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                     <aspxform:XLabel ID="lblAccompanyName" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                             <tr id="UserG" class="bg-white text-center">
                                 <td class="table-secondary TBborder text-center align-middle col-2">
                                     <span name="caseBstar" class="font-red">*</span>
                                      <label  ID="lblSHAdminTitle" runat="server"/>
        
                                 </td>
                                 <td id="UserGApply" class="col-10 TBborder text-left align-middle">
                                     <div class="col-3 text-left">
                                     <cc1:AutoComplete ID="atcSHAdmin" runat="server" ValueField="empno" TextField="empnamec" SearchField="empno,empnamec" >
                                         <Columns>
                                             <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="中文姓名" Width="100px" />
                                         </Columns>                                   
                                     </cc1:AutoComplete>
                                         </div>
                                 </td>
                                  <td id="UserGApprove" class="col-10 TBborder text-left align-middle">
                                      <aspxform:XLabel ID="lblSHAdminName" runat="server"></aspxform:XLabel>
                                 </td>
                             </tr>
                        </table>
                    </div>

                    <div class="mt-4">
                        <table id="tableD1" runat="server" class="table table-bordered">
                            <thead>
                                <tr class="text-center table-secondary">
                                    <td class="TBborder align-middle" style="width:5%"></td>
                                    <td class="TBborder align-middle col-3">
                                          <label  ID="lblClauseTitle" runat="server"/>
                                       
                                    </td>
                                    <td class="TBborder align-middle col-8">
                                         <label  ID="lblContentTitle" runat="server"/>
                                       
                                    </td>
                                   
                                </tr>
                            </thead>
                            <tbody>
                                <tr id="rowD1" class="bg-white text-center">
                                    <td class="Tb-middle TBborder">
                                        <div>
                                            <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                        </div>
                                    </td>
                                    <td class="align-middle TBborder col-3">
                                        <aspxform:XLabel ID="lblClauseName" runat="server"></aspxform:XLabel>
                                        <aspxform:XTextBox ID="hidBpRoleID" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </td>
                                    <td class="align-middle TBborder col-8">
                                         <uc3:ucHtmlText ID="uctContent" runat="server" />  
                                    </td>

                                   
                                </tr>


                            </tbody>
                          
                        </table>

                        <table class="table table-bordered ">
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                     <label  ID="lblFaultMemoTitle" runat="server"/>
                                   
                                </td>
                                <td class="col-10 TBborder text-left">
                                     <uc3:ucHtmlText ID="uctFaultMemo" runat="server" />  
                                 
                                </td>
                            </tr>

                        </table>
                    </div>

                    <div class="mt-4" id="CaseC">

                        <table class="table table-bordered ">
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                     <span name="caseCstar" class="font-red">*</span>
                                     <label  ID="lblFaultReasonTitle" runat="server"/>
                                  
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lbltxtFaultMemoNote1" runat="server" CssClass="TableText font-red"></aspxform:XLabel>
                                     <uc3:ucHtmlText ID="uctFaultReason" runat="server" />  

                                     <aspxform:XTextBox ID="txtFaultReason" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"  TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                     <span name="caseCstar" class="font-red">*</span>
                                    <label  ID="lblCorrectiveTitle" runat="server"/>
                                  
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lbltxtFaultMemoNote2" runat="server" CssClass="TableText font-red"></aspxform:XLabel>
                                     <uc3:ucHtmlText ID="uctCorrective" runat="server" /> 
                                     <aspxform:XTextBox ID="txtCorrective" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"  TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                     <span name="caseCstar" class="font-red">*</span>
                                     <label  ID="lblPreventTitle" runat="server"/>
                                   
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lbltxtFaultMemoNote3" runat="server" CssClass="TableText font-red"></aspxform:XLabel>
                                     <uc3:ucHtmlText ID="uctPrevent" runat="server" /> 
                                     <aspxform:XTextBox ID="txtPrevent" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"  TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
                                   
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                     <span name="caseCstar" class="font-red">*</span>
                                    <label  ID="lblDueDateTitle" runat="server"/>
                                   
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                     <aspxform:XLabel ID="lblDueDate" runat="server"></aspxform:XLabel>
                                     <aspxform:XDateTimePicker ID="dtpDueDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                                   
                                </td>
                            </tr>
                        </table>
                    </div>

                    <div class="mt-4" id="CaseE">

                        <table class="table table-bordered ">
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span name="caseEstar" class="font-red">*</span>
                                     <label  ID="lblImproveMemoTitle" runat="server"/>
                                   
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <uc3:ucHtmlText ID="uctImproveMemo" runat="server" />

                                    <aspxform:XTextBox ID="txtImproveMemo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="3"></aspxform:XTextBox>
                                </td>
                               
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span name="caseEstar" class="font-red">*</span>
                                     <label  ID="lblTrackConfirmTitle" runat="server"/>
                                   
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <div class="row" id="TrackConfirmApply">
                                        <div class="col-4" >
                                             <aspxform:XDropDownList ID="ddlTrackConfirm" runat="server" ></aspxform:XDropDownList> 
                                             
                                        </div>
                                         <div class="col-4">
                                             <aspxform:XTextBox ID="txtTrackConfirmName" runat="server" CssClass="w-100 textarea_none" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                                         </div>
                                        
                                    </div>
                                    <div class="row" id="TrackConfirmApprove">
                                        <label ID="lblTrack2ConfirmName" runat="server" class="ml-1" style="word-break:break-all;word-wrap:break-word" ></label>
                                     </div>
                                 </td>
                               
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span name="caseEstar" class="font-red">*</span>
                                    <label  ID="lblCloseCaseTitle" runat="server"/>
                                   
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                     <div class="row" id="CloseCaseApply">
                                       <div class="col-4">
                                        <aspxform:XDropDownList ID="ddlCloseCase" runat="server"></aspxform:XDropDownList>                                       
                                        <aspxform:XTextBox ID="hidCloseCaseName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                       </div>                                      
                                    </div>
                                     <div class="row" id="CloseCaseApprove">
                                    <aspxform:XLabel ID="lblClose2CaseName" runat="server"></aspxform:XLabel>
                                    </div>
                                </td>
                            </tr>
                           
                        </table>
                    </div>
                     <input type="hidden" id="hidBpStation" runat="server">
                    <aspxform:XTextBox ID="hidSHAdmin" runat="server" HiddenInput="true"></aspxform:XTextBox>
                      <aspxform:XTextBox ID="hidAuditCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                      <aspxform:XTextBox ID="hidAuditDeptno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                      <aspxform:XTextBox ID="hidAuditEmpno" runat="server" HiddenInput="true"></aspxform:XTextBox>

                    <div class="mt-4">
                        <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server" ReadOnly="true" IsShowUploader="true" IsShowUploadTime="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                         <div id="Note" style="display:none">
                            <h2 class="SubTitle" id="lblNote1" runat="server"/>
                             <p class="ListText font-red" id="lblNote2" runat="server"/>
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
        TOPCO.FnAttachmentsReady = function () {
                var bpStation = $("#hidBpStation").val();

            if (bpStation === 'C' || bpStation === 'E') {                 
                        TOPCO.showAllAttachDel(false);                
                }
        }
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApproveShowUI();
           

        });
            validateMsg = {
                NoFaultReasonValue: '<%= PageLangs.Get("eform169_validate_NoCause_analysisValue","原因分析為必填！") %>',
                NoCorrectiveValue: '<%= PageLangs.Get("eform169_validate_NoCorrective_measuresValue","矯正措施為必填！") %>',
                NoPreventValue: '<%= PageLangs.Get("eform169_validate_NoPrecautionsValue","預防措施為必填！") %>',
                NoDueDateValue: '<%= PageLangs.Get("eform169_validate_NoEstimated_completion_dateValue","預計完成日期為必填！") %>',
                NoSHAdminValue: '<%= PageLangs.Get("eform169_validate_NoSHAdminValue","管理代表為必填！") %>',

                NoImproveMemoValue: '<%= PageLangs.Get("eform169_validate_NoImprovement_trackingValue","改善狀況追蹤為必填！") %>',
                NoTrackConfirmValue: '<%= PageLangs.Get("eform169_validate_NoTracking_confirmationValue","追蹤確認為必填！") %>',
                NoCloseCaseValue: '<%= PageLangs.Get("eform169_validate_Noclose_caseValue","是否結案為必填！") %>',
           };
		TOPCO.FnAfterPost = function (data) {
			//送件提交後事件              
        };
		TOPCO.FnAfterRecedeApply = function (data) {
			//退件給申請人事件  
		};	
		TOPCO.FnAfterRecedeOther = function (data) {
			//退件給非申請人事件
		};

        </script>
    </form>
</body>
</html>
