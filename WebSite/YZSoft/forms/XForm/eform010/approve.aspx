<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UCApproveType.ascx" TagName="ucApproveType" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        IsContractForm = true;

        var formData = GetFormData<Form010Data>();
        var masterTable = "FRM010";
        var srv = new FRM010Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_010", "用印申請單");
        var _procSrv = new ProcessService();
        Title = formName;
        uceFormHeader.FormName = formName;
        var bpStation = GetBPstation();
        uceFormFileUpload.ReadOnly = true;

        uctApproveType.CoCode = formData.APP_EFORM_COMMON.Cocode;
        uctApproveType.DeptNo = formData.APP_EFORM_COMMON.ApplyDeptNO;
        if (!uctApproveType.IsActive)
        {
            divApproveType.Visible = false;
        }
        uctApproveType.BindTable = masterTable;
        var groupChairman=_procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董

        #region BPM綁定主表資料欄位
        lblIsGroupProject.XDataBind = lblIsGroupProject.GetBPMBindingString(masterTable);
        lblSealType.XDataBind = lblSealType.GetBPMBindingString(masterTable);
        chkIsAddInvoiceSeal.XDataBind = chkIsAddInvoiceSeal.GetBPMBindingString(masterTable);
        chkIsAddOtherSeal.XDataBind = chkIsAddOtherSeal.GetBPMBindingString(masterTable);
        lblDocumentType.XDataBind = lblDocumentType.GetBPMBindingString(masterTable);
        uctDocumentType_OtherDesc.XDataBind = uctDocumentType_OtherDesc.GetBPMBindingString(masterTable);
        hidDocumentTypeId.XDataBind = hidDocumentTypeId.GetBPMBindingString(masterTable);
        linkContractCode.XDataBind = linkContractCode.GetBPMBindingString(masterTable);
        hidContractCode.XDataBind = hidContractCode.GetBPMBindingString(masterTable);
        hidReturnOriginalContractId.XDataBind = hidReturnOriginalContractId.GetBPMBindingString(masterTable);
        hidReturnOriginalContract.XDataBind = hidReturnOriginalContract.GetBPMBindingString(masterTable);
        rdoSealUseMethodId.XDataBind = rdoSealUseMethodId.GetBPMBindingString(masterTable);
        hidSealUseMethod.XDataBind = hidSealUseMethod.GetBPMBindingString(masterTable);
        lblBorrowDate.XDataBind = lblBorrowDate.GetBPMBindingString(masterTable);
        lblExpectedReturnDate.XDataBind = lblExpectedReturnDate.GetBPMBindingString(masterTable);
        lblReturnDate.XDataBind = lblReturnDate.GetBPMBindingString(masterTable);
        dtpReturnDate.XDataBind = dtpReturnDate.GetBPMBindingString(masterTable);
        lblCustomerName.XDataBind = lblCustomerName.GetBPMBindingString(masterTable);
        lblInvoiceDate.XDataBind = lblInvoiceDate.GetBPMBindingString(masterTable);
        lblInvoiceNo.XDataBind = lblInvoiceNo.GetBPMBindingString(masterTable);
        lblGist.XDataBind = lblGist.GetBPMBindingString(masterTable);
        lblSealType_OtherDesc.XDataBind = lblSealType_OtherDesc.GetBPMBindingString(masterTable);
        uctAddOtherSealDesc.XDataBind = uctAddOtherSealDesc.GetBPMBindingString(masterTable);
        uctDescription.XDataBind = uctDescription.GetBPMBindingString(masterTable);
        uceBothScanDoc.XDataBind = uceBothScanDoc.GetBPMBindingString(masterTable, colName: "BothScanDoc");
        hidLegalEmpNo.XDataBind = hidLegalEmpNo.GetBPMBindingString(masterTable);
        hidSalesmanEmpNo.XDataBind = hidSalesmanEmpNo.GetBPMBindingString(masterTable);
        hidSealTypeId.XDataBind = hidSealTypeId.GetBPMBindingString(masterTable);
        hidSealID.XDataBind = hidSealID.GetBPMBindingString(masterTable);
        #endregion

        lblIsGroupProject.HiddenExpress = string.Format("javascript('lblIsGroupProjecttran',{0})", lblIsGroupProject.XDataBind);
        lblBorrowDate.HiddenExpress = string.Format("javascript('BorrowDateformat',{0})", lblBorrowDate.XDataBind);
        lblExpectedReturnDate.HiddenExpress = string.Format("javascript('ExpectedReturnDateformat',{0})", lblExpectedReturnDate.XDataBind);
        lblReturnDate.HiddenExpress = string.Format("javascript('ReturnDateformat',{0})", lblReturnDate.XDataBind);
        lblCustomerName.HiddenExpress = string.Format("javascript('CustomerName',{0})", lblCustomerName.XDataBind);
        lblInvoiceDate.HiddenExpress = string.Format("javascript('InvoiceDateformat',{0})", lblInvoiceDate.XDataBind);
        lblInvoiceNo.HiddenExpress = string.Format("javascript('InvoiceNo',{0})", lblInvoiceNo.XDataBind);
        lblSealType_OtherDesc.HiddenExpress = string.Format("javascript('SealType_OtherDesc',{0})", lblSealType_OtherDesc.XDataBind);
        hidReturnOriginalContractId.HiddenExpress = string.Format("javascript('ReturnOriginalContractId',{0})", hidReturnOriginalContractId.XDataBind);
        hidContractCode.HiddenExpress = string.Format("javascript('linkContractCode',{0})", hidContractCode.XDataBind);
        hidBpStation.Value = bpStation;


        //非崇越(A)公司階層主管D中集團董事長的前一個簽核者關卡且申請人的直屬主管不為集董時，顯示上呈按鈕
        if (FormSetting.IsShowReportTo && formData.APP_EFORM_COMMON.Cocode!="A" && bpStation.Equals("D") && LoginUser.UserID.Equals(srv.ReportToPreSigner(formData, LoginUser)) && srv.CheckSupervisorGC(formData, LoginUser))
        {
            uceFormApply.HasReportTo = true;
            hidIsReportToChairman.Value = "NO"; //送件的狀態判斷，送件略過集董
        }

        divchkROCId.Visible = false;
        chkROCIdItem1.Enabled = false;
        chkROCIdItem2.Enabled = false;
        divOtherDesc.Visible = false;
        divAddOtherSealDesc.Visible = false;
        chkROCIdItem1.Checked = true;

        if (bpStation == "B" || bpStation == "C")
        {
            if (formData.FRM010.DocumentTypeId!="Z.7")
            {
                if (srv.Checklegal(LoginUser.CoCode, LoginUser.UserID))
                {

                    divchkROCId.Visible = true;
                    uceFormFileUpload.ReadOnly = false;
                    chkROCIdItem2.Enabled = true;
                }
            }
        }
        else
        {
            if (!string.IsNullOrEmpty(formData.FRM010.ReturnOriginalContractId))
            {
                divchkROCId.Visible = true;
            }

        }

        if (bpStation == "K" || bpStation == "FINISHLEGAL" )
        {
            uceBothScanDoc.ReadOnly = false;
        }
        else
        {
            uceBothScanDoc.ReadOnly = true;
        }

        if (bpStation == "K" || bpStation == "B" || bpStation == "D")
        {
            uceFormApply.HasUnderstand = true;
        }


        if (!string.IsNullOrEmpty(formData.FRM010.DocumentType_OtherDesc))
        {
            divOtherDesc.Visible = true;
        }

        if (!string.IsNullOrEmpty(formData.FRM010.AddOtherSealDesc))
        {
            divAddOtherSealDesc.Visible = true;
        }

        hfTempData.Value = GetJsonFormData<Form010Data>();
        hidGroupChairman.Value = groupChairman;
        hidDestinationUserD.Value = formData.FRM010.DestinationUserD;

        ucSelectCoSign.AssignDestinationUserColName = "DestinationUserB";

        InitializeLang();
    }
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {

        foreach (ListItem listItem in rdoSealUseMethodId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform010_SealUseMethod_{0}", listItem.Value), listItem.Text);
        }
        chkROCIdItem1.Text = PageLangs.Get("EForm010_ReturnOriginalContract_1", "掃描檔上傳本表單");
        chkROCIdItem2.Text = PageLangs.Get("EForm010_ReturnOriginalContract_2", "正本繳回法務室");
        chkIsAddInvoiceSeal.Text = PageLangs.Get("eform010_chkIsAddInvoiceSeal_1","加蓋發票章");
        chkIsAddOtherSeal.Text = PageLangs.Get("EForm010_chkIsAddInvoiceSeal_2","加蓋其他章(請說明)");
        uceBothScanDoc.LabelName = PageLangs.Get("eform010_BothScanDoc", "雙方用印後文件掃描檔上傳");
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
    <script src="../../scripts/eForm/eform010.js?20250821001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <br />
                    <!-- 各表單內容 -->
                    <div id="divApproveType" class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm010_ApproveType", "簽核類別")%>
                            </div>
                            <div class="col-10 ContentB">
                                <uc3:ucApproveType ID="uctApproveType" runat="server" ReadOnly="true" />
                            </div>
                        </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_IsGroupProject", "集團專案")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XLabel ID="lblIsGroupProject" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span style="color: blue">
                                <%=PageLangs.Get("EForm010_SealType", "用印種類")%>
                            </span>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-4 ContentA AlignL">

                                <aspxform:XLabel ID="lblSealType" runat="server"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidSealTypeId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder" id="divSealType_OtherDesc">
                        <div class="col-2 Title bg-gray">

                            <%= PageLangs.Get("eform010_SealType_OtherDesc","其它用印種類說明") %>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblSealType_OtherDesc" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_IsAddInvoiceSeal", "加蓋章")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkIsAddInvoiceSeal" runat="server" class="form-check-input" type="checkbox" checkedValue="1" Text="" Enabled="false"/>
                            </div>
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkIsAddOtherSeal" runat="server" class="form-check-input" type="checkbox" checkedValue="1" Text="" Enabled="false" />
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder" id="divAddOtherSealDesc"  runat="server">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_AddOtherSealDesc", "加蓋其他章種類說明")%>
                        </div>
                       
                         <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctAddOtherSealDesc" runat="server" />
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span style="color: blue">
                                <%=PageLangs.Get("EForm010_DocumentType", "文件性質")%>
                            </span>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-10 ContentA AlignL">
                                <aspxform:XLabel ID="lblDocumentType" runat="server"></aspxform:XLabel>                               
                                <aspxform:XTextBox ID="hidDocumentTypeId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder" id="divOtherDesc" runat="server">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_DocumentType_OtherDesc", "其他文件性質說明")%>
                        </div>
                      
                         <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctDocumentType_OtherDesc" runat="server" />
                        </div>
                    </div>

                    <div class="row TBborder" id="divContractCode">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_ContractCode", "合約案號")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-10 tr-box AlignL">
                                <aspxform:XHyperLink ID="linkContractCode" runat="server" Target="_blank"></aspxform:XHyperLink>                                                              
                            </div>
                             <div class="col-10 tr-box AlignL" id="divhidContractCode">
                                 <aspxform:XTextBox ID="hidContractCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                 </div>
                        </div>
                    </div>

                    <div class="row TBborder" id="divchkROCId"  runat="server">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_chkROCId", "正本繳回歸檔")%>
                        </div>

                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkROCIdItem1" runat="server" type="checkbox" checkedValue="1" />
                            </div>
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkROCIdItem2" runat="server" type="checkbox" checkedValue="1" />
                            </div>
                        </div>

                    </div>
                    <div class="row TBborder" id="divReturnOriginalContract"  style="display:none" runat="server">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_ReturnOriginalContract", "正本繳回歸檔代號")%>
                        </div>

                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XTextBox ID="hidReturnOriginalContractId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidReturnOriginalContract" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>
                   
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">

                            <%= PageLangs.Get("EForm010_SealUseMethod","用印方式") %>
                        </div>
                        <div class="col-4 ContentB BrText bg_yellw AlignL">
                            <div class="col-12 tr-box">
                                <aspxform:XRadioButtonList ID="rdoSealUseMethodId" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Selected="True" Value="1">社內用印</asp:ListItem>
                                    <asp:ListItem Value="2">社外借出</asp:ListItem>
                                </aspxform:XRadioButtonList>

                            </div>
                        </div>
                        <div class="col-4 ContentB BrText bg_yellw AlignL" id="divSealUseMethod">
                            <aspxform:XTextBox ID="hidSealUseMethod" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>



                    <div class="row TBborder" id="divBorrowDate">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_BorrowDate", "借出日期")%>
                        </div>

                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XLabel ID="lblBorrowDate" runat="server"></aspxform:XLabel>

                            </div>
                        </div>
                    </div>

                    <div class="row TBborder" id="divExpectedReturnDate">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_ExpectedReturnDate", "預計歸還日")%>
                        </div>

                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XLabel ID="lblExpectedReturnDate" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder" id="divReturnDate">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_ReturnDate", "實際歸還日")%>
                        </div>

                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-5 ContentB">
                                <aspxform:XDateTimePicker ID="dtpReturnDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                               
                            </div>
                             <div class="col-5 ContentB" id="divlblReturnDate">
                                 <aspxform:XLabel ID="lblReturnDate" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder" id="divCustomerName">
                        <div class="col-2 Title bg-gray">

                            <%= PageLangs.Get("EForm010_CustomerName","客戶名稱") %>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblCustomerName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder" id="divInvoiceDate">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_InvoiceDate", "發票日期")%>
                        </div>

                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XLabel ID="lblInvoiceDate" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder" id="divInvoiceNo">
                        <div class="col-2 Title bg-gray">

                            <%= PageLangs.Get("EForm010_InvoiceNo","發票號碼") %>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblInvoiceNo" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">

                            <%= PageLangs.Get("EForm010_Gist","主旨") %>
                        </div>
                        <div class="col-10 ContentB">                            
                            <aspxform:XLabel ID="lblGist" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_Description", "說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctDescription" runat="server" />
                        </div>
                    </div>

                    <div class="row TBborder" id="divLegalEmpNo" style="display:none">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_LegalEmpNo", "法務承辦")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="hidLegalEmpNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder" id="divSalesmanEmpNo" style="display:none">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_SalesmanEmpNo", "業務承辦")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="hidSalesmanEmpNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    
                    <div class="row TBborder" id="divSealID" style="display:none">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_SealID", "執行秘書")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="hidSealID" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <br />

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" IsShowUploader="true"></uc3:uceFormFileUpload>                  
                    <uc3:uceFormFileUpload ID="uceBothScanDoc" runat="server"  IsShowUploader="true" ReadOnly="true" AfterReady="allowBothScanReadFiles"></uc3:uceFormFileUpload>                  
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true" IsShowOptionFiles="false" allowScanDocReadFiles="false"></uc3:ucUsereFormHistory>

                    <div id="divFirstCaption" runat="server">
                         <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm010_caption", "說明：")%>
                        </h2>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm010_ApproveCaption_0", "1.用印申請流程回到發起人後，請按「送件」至下一節點：印章保管人。並準備欲用印文件，至印章保管人處用印。無須印出【用印申請單】。")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm010_ApproveCaption_1", "2.若欲用印文件與原用印申請說明不符，印章保管人將回退此流程，請發起人重起簽核流程。")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm010_ApproveCaption_2", "3.若申請人部門與用印文件所屬部門不同時，請會簽「用印文件所屬部門主管」，謝謝。")%>
                        </p>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm010_ApproveCaption_3", "4.本表單屬機密性文件，表單之申請人及其階層主管方可列印/複製內容/附檔，會簽人員等需列印或複製本表單者，敬請 提報[機密文件複製申請表]申請，感謝配合。")%>
                        </p>
                    </div>
                    <br />
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply ID="uceFormApply" runat="server" IsShowOptionFiles="true"></uc3:uceFormApply>
                </div>
            </section>
            <footer>
                <div>
                    <input type="hidden" id="hidBpStation" runat="server">
                    <input type="hidden" id="hidIsShowApproveType" runat="server" />
                    <input type="hidden" id="hidIsReportToChairman" runat="server" />
                    <input type="hidden" id="hfTempData" runat="server">
                    <input type="hidden" id="hfTempDataDid" runat="server">
                    <input type="hidden" id="hfDataPid" runat="server">
                    <input type="hidden" id="hfDataTid" runat="server">
                    <input type="hidden" id="hfIsReject" runat="server" value = "N">
                    <input type="hidden" id="hidDestinationUserD" runat="server">
                    <input type="hidden" id="hidGroupChairman" runat="server">

                </div>
            </footer>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return DoTransaction(data, action);
            }

            TOPCO.FnBeforeSubmit = function (data, action) {
                //送件前事件            
                return DoTransaction(data, action);
            }

            TOPCO.FnAfterRecedeApply = function (data) {
                //退件給申請人事件
                return RecedeTXN(true);
            };

            TOPCO.FnsReady.push(function () {
                //表單載入後事件  
                                          
            });

            validateMsg = {
                uctApproveTypeValue: "<%= PageLangs.Get("eform010_validate_uctApproveType","請選擇簽核類別！") %>",
                IsGroupProjectValueY: "<%= PageLangs.Get("EForm010_Msg_IsGroupProjectY","是") %>",
                IsGroupProjectValueN: "<%= PageLangs.Get("EForm010_Msg_IsGroupProjectN","否") %>",
                OriginalContractValue1: "<%= PageLangs.Get("eform010_validate_OriginalContract_1","掃描檔上傳本表單;") %>",
                OriginalContractValue2: "<%= PageLangs.Get("eform010_validate_OriginalContract_2","正本繳回法務室;") %>",
                OriginalContractValue3: "<%= PageLangs.Get("eform010_validate_OriginalContract_3","請勾選正本繳回歸檔!") %>",
                SealCustodianValue: "<%= PageLangs.Get("eform010_validate_SealCustodian","實際歸還日為必填!") %>",
                CompareDatesValue2: "<%= PageLangs.Get("eform010_validate_CompareDates_2","實際歸還日不能早於借出日期！") %>",
                NoAttachedValue: "<%= PageLangs.Get("eform010_validate_NoAttached","請上傳雙方用印後文件掃描檔！") %>",
                DescriptionValue: "<%= PageLangs.Get("eform010_validate_Description","請填寫說明！") %>",
                ReminderValue: "<%= PageLangs.Get("EForm010_Reminder","（正本稽催）") %>",
                FormNameValue: "<%= PageLangs.Get("eform010_validate_FormName","用印申請單") %>",
            };

            $('input[name=rdoSealUseMethodId]').attr("disabled", true);                    

            function GetPreSiteURL() {

                var PreSiteURL = '<%= System.Configuration.ConfigurationManager.AppSettings["PreSiteURL"] %>';
                return PreSiteURL;
            }
            
        </script>
    </form>
</body>
</html>
