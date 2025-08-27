<%@ Page Language="C#" Inherits="BaseForm" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3"%>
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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcApproveType.ascx " TagName="ucApproveType" TagPrefix="uc3" %>


<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM010";
        var srv = new FRM010Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_010", "用印申請單");
        Title = formName;
        uceFormHeader.FormName = formName;

        if (!uctApproveType.IsActive)
        {
            divApproveType.Visible = false;
            hidIsShowApproveType.Value = "false";
        }
        #region BPM綁定主表資料欄位

        uctApproveType.BindTable = masterTable;
        chkIsGroupProject.XDataBind = chkIsGroupProject.GetBPMBindingString(masterTable);
        ddlSealTypeId.XDataBind = ddlSealTypeId.GetBPMBindingString(masterTable);
        hidSealType.XDataBind = hidSealType.GetBPMBindingString(masterTable);
        chkIsAddInvoiceSeal.XDataBind = chkIsAddInvoiceSeal.GetBPMBindingString(masterTable);
        chkIsAddOtherSeal.XDataBind = chkIsAddOtherSeal.GetBPMBindingString(masterTable);
        ddlDocumentTypeId.XDataBind = ddlDocumentTypeId.GetBPMBindingString(masterTable);
        hidDocumentType.XDataBind = hidDocumentType.GetBPMBindingString(masterTable);
        txtDocumentType_OtherDesc.XDataBind = txtDocumentType_OtherDesc.GetBPMBindingString(masterTable);
        hidContractCode.XDataBind = hidContractCode.GetBPMBindingString(masterTable);
        hidReturnOriginalContractId.XDataBind = hidReturnOriginalContractId.GetBPMBindingString(masterTable);
        hidReturnOriginalContract.XDataBind = hidReturnOriginalContract.GetBPMBindingString(masterTable);
        rdoSealUseMethodId.XDataBind = rdoSealUseMethodId.GetBPMBindingString(masterTable);
        hidSealUseMethod.XDataBind = hidSealUseMethod.GetBPMBindingString(masterTable);
        dtpBorrowDate.XDataBind = dtpBorrowDate.GetBPMBindingString(masterTable);
        dtpExpectedReturnDate.XDataBind = dtpExpectedReturnDate.GetBPMBindingString(masterTable);
        dtpReturnDate.XDataBind = dtpReturnDate.GetBPMBindingString(masterTable);
        txtCustomerName.XDataBind = txtCustomerName.GetBPMBindingString(masterTable);
        dtpInvoiceDate.XDataBind = dtpInvoiceDate.GetBPMBindingString(masterTable);
        txtInvoiceNo.XDataBind = txtInvoiceNo.GetBPMBindingString(masterTable);
        txtGist.XDataBind = txtGist.GetBPMBindingString(masterTable);
        txtSealType_OtherDesc.XDataBind = txtSealType_OtherDesc.GetBPMBindingString(masterTable);
        txtAddOtherSealDesc.XDataBind = txtAddOtherSealDesc.GetBPMBindingString(masterTable);
        txtDescription.XDataBind = txtDescription.GetBPMBindingString(masterTable);
        hidLegalEmpNo.XDataBind = hidLegalEmpNo.GetBPMBindingString(masterTable);
        hidSalesmanEmpNo.XDataBind = hidSalesmanEmpNo.GetBPMBindingString(masterTable);
        hidSealID.XDataBind = hidSealID.GetBPMBindingString(masterTable);
        hidHRID.XDataBind = hidHRID.GetBPMBindingString(masterTable);
        hidCDLID.XDataBind = hidCDLID.GetBPMBindingString(masterTable);

        #endregion

        hidSealType.Express = string.Format("javascript('SealTypeChange',{0})", ddlSealTypeId.XDataBind);
        hidSealType.HiddenExpress = string.Format("javascript('SealTypeChange',{0})", ddlSealTypeId.XDataBind);
        hidDocumentType.Express = string.Format("javascript('DocumentTypeChange',{0})", ddlDocumentTypeId.XDataBind);
        hidDocumentType.HiddenExpress = string.Format("javascript('DocumentTypeChange',{0})", ddlDocumentTypeId.XDataBind);


        hidSealUseMethod.Express = string.Format("javascript('SealUseMethodChange',{0})", rdoSealUseMethodId.XDataBind);
        hidSealUseMethod.HiddenExpress = string.Format("javascript('SealUseMethodChange',{0})", rdoSealUseMethodId.XDataBind);
        chkIsAddOtherSeal.HiddenExpress = string.Format("javascript('IsAddOtherSeal',{0})", chkIsAddOtherSeal.XDataBind);
        hidContractCode.HiddenExpress = string.Format("javascript('linkContractCode',{0})", hidContractCode.XDataBind);


        if (Request["did"] != null)
        {
            hfTempDataDid.Value = Request["did"].ToString();
        }
        else if (Request["tid"] != null)
        {
            hfDataTid.Value = Request["tid"].ToString();
            if (Request["pid"] != null)
            {
                hfDataPid.Value = Request["pid"].ToString();
            }
            hfIsReject.Value = "Y";
        }

        hidBpStation.Value = GetBPstation();
        hfTempData.Value = GetJsonFormData<Form010Data>();

        Bind(srv);
        InitializeLang();


        if (LoginUser.CoCode != "T" && LoginUser.CoCode != "B" && LoginUser.CoCode != "T03")
        {
            this.divFirstCaption.Visible = true;
            this.divSecondCaption.Visible = false;
        }
        else
        {
            this.divFirstCaption.Visible = false;
            this.divSecondCaption.Visible = true;
        }

    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM010Service srv)
    {
        var formData = GetFormData<Form010Data>();
        if (formData != null)
        {
            ddlSealTypeId.DataSource = srv.GetSealType(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyDeptNO);
        }
        else
        {
            ddlSealTypeId.DataSource = srv.GetSealType(LoginUser.CoCode, LoginUser.UserDeptNo);
        }
        ddlSealTypeId.DataBind();
        ddlSealTypeId.Items.Insert(0, new ListItem("", ""));//下拉選單起始空

        ddlDocumentTypeId.Items.Insert(0, new ListItem("", ""));//下拉選單起始空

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

        foreach (ListItem listItem in ddlSealTypeId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform010_SealType_{0}", listItem.Value), listItem.Text);
        }

        foreach (ListItem listItem in ddlDocumentTypeId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform010_DocumentType_{0}", listItem.Value), listItem.Text);
        }

        chkROCIdItem1.Text = PageLangs.Get("EForm010_ReturnOriginalContract_1", "掃描檔上傳本表單");
        chkROCIdItem2.Text = PageLangs.Get("EForm010_ReturnOriginalContract_2", "正本繳回法務室");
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
    <script src="../../scripts/eForm/eform010.js?20250821002"></script>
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
                    <br />
                    
                    <!-- 各表單內容 -->
                    <div style="display:none">
                        <aspxform:XCheckBox ID="XCheckBox3" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox4" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox5" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox6" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox7" runat="server" />
                        <aspxform:XCheckBox ID="XCheckBox8" runat="server" />
                        </div>
                   <div id="divApproveType" class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm010_ApproveType", "簽核類別")%>
                            </div>
                            <div class="col-10 ContentB">
                                <uc3:ucApproveType ID="uctApproveType" runat="server" ReadOnly="false" />
                            </div>
                        </div>


                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_IsGroupProject", "集團專案")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkIsGroupProject" runat="server" class="form-check-input" type="checkbox" checkedValue="Y"  Text=" "/>
                                <%= PageLangs.Get("eform010_chkAddInvoiceSeal","集團專案") %>
                             
                            </div>
                        </div>                                     
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span style="color:blue" >
                            <%=PageLangs.Get("EForm010_SealType", "用印種類")%>
                            </span>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                            <div class="col-4 ContentA AlignL" >
                            <aspxform:XDropDownList ID="ddlSealTypeId" runat="server" Width="100%" DataTextField="SealType" DataValueField="SealTypeId" SearchField="SealTypeId" onchange="" ></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidSealType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        </div>                                     
                    </div>

                    <div class="row TBborder" id="divSealType_OtherDesc" >
                        <div class="col-2 Title bg-gray">
                           
                            <%= PageLangs.Get("EForm010_SealType_OtherDesc","其它用印種類說明") %>
                        </div>
                        <div class="col-10 ContentB">                            
                            <aspxform:XTextBox ID="txtSealType_OtherDesc" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                         </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_IsAddInvoiceSeal", "加蓋章")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                            <div class="col-10 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkIsAddInvoiceSeal" runat="server" class="form-check-input" type="checkbox" checkedValue="Y"  Text=" "/>
                                <%= PageLangs.Get("eform010_chkIsAddInvoiceSeal_1","加蓋發票章") %>
                             </div>
                             <div class="col-10 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkIsAddOtherSeal" runat="server" class="form-check-input" type="checkbox" checkedValue="Y"  Text=" "/>
                                 <%= PageLangs.Get("EForm010_chkIsAddInvoiceSeal_2","加蓋其他章(請說明)") %>
                            </div>
                        </div>                                     
                    </div>
          
                    <div class="row TBborder" id="divAddOtherSealDesc" style="display:none">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_AddOtherSealDesc", "加蓋其他章種類說明")%>
                        </div>                       
                        <div class="col-10 ContentB">                            
                            <aspxform:XTextBox ID="txtAddOtherSealDesc" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>                        
                    </div>

                     <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span style="color:blue" >
                            <%=PageLangs.Get("EForm010_DocumentType", "文件性質")%>
                            </span>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                            <div class="col-4 ContentA AlignL" >
                            <aspxform:XDropDownList ID="ddlDocumentTypeId" runat="server" Width="100%" DataTextField="DocumentType" DataValueField="DocumentTypeId" SearchField="DocumentType" onchange="" ></aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidDocumentType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            
                        </div>
                             
                             <p class="ListText font-red" style="color:red">
                            <%=PageLangs.Get("EForm010_caption_0", "請慎選文件性質，避免誤選重送致延誤用印時程。")%>
                        </p>
                              <p class="ListText font-red" style="color:red">
                            <%=PageLangs.Get("EForm010_caption_1", "1.當合約簽訂，流程會給法務主管，且自動帶出合約案號。")%>
                        </p>
                             <p class="ListText font-red" style="color:red">
                            <%=PageLangs.Get("EForm010_caption_2", "2.當銀行往來，流程會給財務主管。")%>
                        </p>
                              <p class="ListText font-red" style="color:red">
                            <%=PageLangs.Get("EForm010_caption_3", "3.背書保證：用印種類請選擇登錄印鑑，文件性質請選擇背書保證合約。")%>
                        </p>
                              <p class="ListText font-red" style="color:red">
                            <%=PageLangs.Get("EForm010_caption_4", "4.客戶訂單：請附加「用印的訂單」與「ERP簽核完成的訂單」。")%>
                        </p>
                              <p class="ListText font-red" style="color:red">
                            <%=PageLangs.Get("EForm010_caption_5", "5.產品物質保證，包括: 化學物質成份確認、REACH/ROHS調查、化學品管理符合性、環保要求確認等。")%>
                        </p>                          
                        </div>                                     
                    </div>

                    <div class="row TBborder" id="divOtherDesc">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_DocumentType_OtherDesc", "其他文件性質說明")%>
                        </div>
                        
                        <div class="col-10 ContentB">                            
                            <aspxform:XTextBox ID="txtDocumentType_OtherDesc" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                    </div>

                    <div class="row TBborder" id="divContractCode">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_ContractCode", "合約案號")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                            <div class="col-8 tr-box AlignL">                                                                                                                      
                               <aspxform:XHyperLink ID="linkContractCode" runat="server" Target="_blank"></aspxform:XHyperLink>                                
                             </div>  
                            
                        </div>
                        
                        <div class="col-4 ContentA AlignL" style="display:none">
                            <aspxform:XTextBox ID="hidContractCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>

                   
                    <div class="row TBborder" id="divchkROCId" style="display:none">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_chkROCId", "正本繳回歸檔")%>
                        </div>
                        
                         <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkROCIdItem1" runat="server"  type="checkbox" checkedValue="1" />
                                <aspxform:XCheckBox ID="chkROCIdItem2" runat="server"  type="checkbox" checkedValue="1"  />                                 
                            </div>
                        </div>

                        <aspxform:XTextBox ID="hidReturnOriginalContractId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidReturnOriginalContract" runat="server" HiddenInput="true"></aspxform:XTextBox>
                    </div>

                                 
                     <div class="row TBborder">
  <div class="col-2 Title bg-gray">
                                                     
                            <%= PageLangs.Get("EForm010_SealUseMethod","用印方式") %>
                        </div>
                    <div class="col-4 ContentB BrText bg_yellw AlignL">
                            <div class="col-12 tr-box">                                                                                                 
                                   <aspxform:XRadioButtonList id="rdoSealUseMethodId" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Selected="True" Value="1">社內用印</asp:ListItem>
                                    <asp:ListItem Value="2">社外借出</asp:ListItem>                                                                
                                </aspxform:XRadioButtonList>
                                                          
                            </div>                         
                        </div>    
                          <div class="col-4 ContentB BrText bg_yellw AlignL" id="divSealUseMethod">
                               <aspxform:XTextBox ID="hidSealUseMethod" runat="server" HiddenInput="true" ></aspxform:XTextBox>
                              </div>
                        </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_BorrowDate", "借出日期")%>
                        </div>
                        
                         <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XDateTimePicker ID="dtpBorrowDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"/>                                 
                            </div>
                        </div>                  
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_ExpectedReturnDate", "預計歸還日")%>
                        </div>
                        
                         <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XDateTimePicker ID="dtpExpectedReturnDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  Enabled="false" />                                 
                            </div>
                        </div>                  
                    </div>

                    <div class="row TBborder" id="divReturnDate" style="display:none">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_ReturnDate", "實際歸還日")%>
                        </div>
                        
                         <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XDateTimePicker ID="dtpReturnDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />                                 
                            </div>
                        </div>                  
                    </div>

                      <div class="row TBborder" id="divCustomerName">
                        <div class="col-2 Title bg-gray">
                           
                            <%= PageLangs.Get("EForm010_CustomerName","客戶名稱") %>
                        </div>
                        <div class="col-10 ContentB">                            
                            <aspxform:XTextBox ID="txtCustomerName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                         </div>

                    <div class="row TBborder" id="divInvoiceDate" style="display:none">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_InvoiceDate", "發票日期")%>
                        </div>
                        
                         <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XDateTimePicker ID="dtpInvoiceDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />                                 
                            </div>
                        </div>                  
                    </div>

                    <div class="row TBborder" id="divInvoiceNo" style="display:none">
                        <div class="col-2 Title bg-gray">
                           
                            <%= PageLangs.Get("EForm010_InvoiceNo","發票號碼") %>
                        </div>
                        <div class="col-10 ContentB">                            
                            <aspxform:XTextBox ID="txtInvoiceNo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                         </div>
                    
                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                           
                            <%= PageLangs.Get("EForm010_Gist","主旨") %>
                        </div>
                        <div class="col-10 ContentB">                            
                            <aspxform:XTextBox ID="txtGist" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                         </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm010_Description", "說明")%>
                        </div>
                        <div class="col-10 ContentB">
                           <aspxform:XTextBox ID="txtDescription" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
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
                            <aspxform:XTextBox ID="hidHRID" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidCDLID" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <br />

                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server" IsShowUploader="true"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" IsShowOptionFiles="true" IsAttachOptionFiles="true" AfterShowUpFiles="afterShowUpFiles" OnClientSelectedValueChanged="formSelectedValueChanged"></uc3:ucUsereFormHistory>

                    <div id="divFirstCaption" runat="server" >
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm010_caption", "說明：")%>
                        </h2>
                    <p class="ListText font-red" style="color:#831E16" >
                            <%=PageLangs.Get("EForm010_ApplyFirstCaption_0", "1.用印申請流程回到發起人後，請按「送件」至下一節點：印章保管人。並準備欲用印文件，至印章保管人處用印。無須印出【用印申請單】。")%>
                        </p>
                              <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm010_ApplyFirstCaption_1", "2.若欲用印文件與原用印申請說明不符，印章保管人將回退此流程，請發起人重起簽核流程。")%>                            
                        </p>
                             <p class="ListText font-red" style="color:#831E16">                      
                            <%=PageLangs.Get("EForm010_ApplyFirstCaption_2", "3.管理規章第八章第五項<a href='http://eip.topco-global.com/tw/Pages/KM.aspx' target='_blank'>「印章管理」</a>，請直接點選該連結路徑：eKM>規章制度>高科技>崇越科技>經營管理>管理規章")%>
                        </p>
                              <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm010_ApplyFirstCaption_3", "4.<a href='http://eip.topco-global.com/tw/Pages/KM.aspx' target='_blank'>用印暨工程專用章刻製說明</a>，請直接點選該連結路徑：文件中心>崇越科技>稽核室公告>公告說明>用印暨工程專用章刻製說明")%>
                        </p>
                              <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm010_ApplyFirstCaption_4", "5.若申請人部門與用印文件所屬部門不同時，請會簽「用印文件所屬部門主管」，謝謝。")%>
                        </p>
                    </div>
                    <div id="divSecondCaption" runat="server">
                         <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm010_caption", "說明：")%>
                        </h2>
                    <p class="ListText font-red" style="color:#831E16" >
                            <%=PageLangs.Get("EForm010_Secondcaption_0", "請慎選文件性質，避免誤選重送致延誤用印行程")%>
                        </p>
                              <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm010_Secondcaption_1", "1.大額行政合同：超過20萬人民幣。大額業務合同：超過100萬人民幣。")%>                            
                        </p>
                             <p class="ListText font-red" style="color:#831E16">                      
                            <%=PageLangs.Get("EForm010_Secondcaption_2", "2.當銀行往來，需會簽總公司財務主管。")%>
                        </p>
                              <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm010_Secondcaption_3", "3.若申請人部門與用印文件所屬部門不同時，請會簽「用印文件所屬部門主管」，謝謝。")%>
                        </p>
                             
                    </div>   
                    
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>

                    
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidIsShowApproveType" runat="server" />
                <input type="hidden" id="hfTempData" runat="server">
                <input type="hidden" id="hfTempDataDid" runat="server">
                <input type="hidden" id="hfDataPid" runat="server">
                <input type="hidden" id="hfDataTid" runat="server">
                <input type="hidden" id="hfIsReject" runat="server" value = "N">
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
            return DoTransaction(data);
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return DoTransaction(data);
		}
		
		TOPCO.FnsReady.push(function () {
            //表單載入後事件
       
            TOPCO.lockRejectForm();
        });

            validateMsg = {
                uctApproveTypeValue: "<%= PageLangs.Get("eform010_validate_uctApproveType","請選擇簽核類別！") %>",
                uctProjValue: "<%= PageLangs.Get("eform010_validate_uctProj","請選擇專案案號！") %>",
                ddlApplyTypeValue: "<%= PageLangs.Get("eform010_validate_ddlApplyType","類別為必填！") %>",
                ContractUsageCountValue: "<%= PageLangs.Get("eform010_validate_ContractUsageCount","合約撰擬審閱單只能用一次!") %>",
                ChecklatestContractValue: "<%= PageLangs.Get("eform010_validate_ChecklatestContract","該合約案號已有新歸檔的合約撰擬審閱單!") %>",
                SealUseMethodValue1: "<%= PageLangs.Get("eform010_validate_SealUseMethod_1","社內用印") %>",
                SealUseMethodValue2: "<%= PageLangs.Get("eform010_validate_SealUseMethod_2","社外借出") %>",
                NoContractNumValue: "<%= PageLangs.Get("eform010_validate_NoContractNum","此附加表單沒有合約案號!") %>",
                AttachInValue: "<%= PageLangs.Get("eform010_validate_AttachIn","所選的附加表單檔案已經帶入!") %>",
                OriginalContractValue1: "<%= PageLangs.Get("eform010_validate_OriginalContract_1","掃描檔上傳本表單;") %>",
                OriginalContractValue2: "<%= PageLangs.Get("eform010_validate_OriginalContract_2","正本繳回法務室;") %>",
                BorrowDateValue: "<%= PageLangs.Get("eform010_validate_BorrowDate","請填寫借出日期!") %>",
                ExpectedReturnDateValue: "<%= PageLangs.Get("eform010_validate_ExpectedReturnDate","請填寫預計歸還日!") %>",
                CustomerNameValue: "<%= PageLangs.Get("eform010_validate_CustomerName","請填寫客戶名稱!") %>",
                InvoiceDateValue: "<%= PageLangs.Get("eform010_validate_InvoiceDate","請填寫發票日期!") %>",
                InvoiceNoValue: "<%= PageLangs.Get("eform010_validate_InvoiceNo","請填寫發票號碼!") %>",
                GistValue: "<%= PageLangs.Get("eform010_validate_Gist","請填寫主旨!") %>",
                SealType_OtherDescValue: "<%= PageLangs.Get("eform010_validate_SealType_OtherDesc","請填寫其它用印種類說明!") %>",
                AddOtherSealDescValue: "<%= PageLangs.Get("eform010_validate_AddOtherSealDesc","請填寫加蓋其他章種類說明!") %>",
                CompareDatesValue: "<%= PageLangs.Get("eform010_validate_CompareDates","預計歸還日不能早於借出日期！") %>",
                PromptInfValue: "<%= PageLangs.Get("eform010_validate_PromptInf_1","附加表單為合約撰擬審閱單時，文件性質必須為【合約簽訂、背書保證合約、行政庶務性非業務性質合約 或 「合約、法律文件/業務類合同或協議/關係企業間背書保證」】!") %>",
                PromptInfValue2: "<%= PageLangs.Get("eform010_validate_PromptInf_2","文件性質選擇【合約簽訂、背書保證合約、行政庶務性非業務性質合約 或 「合約、法律文件/業務類合同或協議/關係企業間背書保證」】時，應附加合約撰擬及審閱單，才能送件!") %>",
                NoAdditionalValue: "<%= PageLangs.Get("eform010_validate_NoAdditional","無上傳附加檔案，該合約撰擬及審閱單不能申請用印！") %>",
                EGContractValue: "<%= PageLangs.Get("eform010_validate_EGContract","文件性質選擇背書保證合約時，用印種類須選擇公章或法人章！") %>",
                ConFirmContractValue: "<%= PageLangs.Get("eform010_validate_ConFirmContract","若您申請用途為合約、登錄或財務印鑑，文件性質請選擇合約簽訂、非合約文件-董事長核准、銀行往來或背書保證合約!") %>",
                SelectCoSignValue: "<%= PageLangs.Get("eform010_validate_SelectCoSign","請選擇會簽人員！") %>",
                FormNameValue: "<%= PageLangs.Get("eform010_validate_FormName","用印申請單") %>",
                DocumentTypeIdValue: "<%= PageLangs.Get("eform010_validate_DocumentTypeId","請選擇用印種類！") %>",
                SealTypeIdValue: "<%= PageLangs.Get("eform010_validate_SealTypeId","請選擇文件性質！") %>",
                DescriptionValue: "<%= PageLangs.Get("eform010_validate_Description","請填寫說明！") %>",
                ReminderValue: "<%= PageLangs.Get("EForm010_Reminder","（正本稽催）") %>",
                DocumentType_OtherDescValue: "<%= PageLangs.Get("EForm010_DocumentType_OtherDesc","請填寫其他文件性質說明!") %>",
                SalesmanEmpNoValue: "<%= PageLangs.Get("EForm010_SalesmanEmpNo","會簽人員必須包含負責業務!") %>",
                LegalEmpNoValue: "<%= PageLangs.Get("EForm010_LegalEmpNo","會簽人員必須包含負責法務!") %>",
                SealIDValue: "<%= PageLangs.Get("EForm010_SealID","會簽人員必須包含執行秘書!") %>",
                HRIDValue: "<%= PageLangs.Get("EForm010_CDLID","會簽人員必須包含人事承辦!") %>",
                CDLIDValue: "<%= PageLangs.Get("EForm010_CDLID","會簽人員必須包含關務部門負責人!") %>",
               
            };
                   
            function GetPreSiteURL() {

                var PreSiteURL = '<%= System.Configuration.ConfigurationManager.AppSettings["PreSiteURL"] %>';
             return PreSiteURL;
            }

            function DocumentTypeMultilingual(DocumentTypevalue) {

                var Multilingual = '';

                if (DocumentTypevalue == '1') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_1","合約簽訂") %>";
                }
                if (DocumentTypevalue == '2') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_2","董事長核准") %>";
                }
                if (DocumentTypevalue == '3') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_3","銀行往來") %>";
                }
                if (DocumentTypevalue == '5') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_5","背書保證合約") %>";
                }
                if (DocumentTypevalue == '6') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_6","投標") %>";
                }
                if (DocumentTypevalue == '7') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_7","INVOICE、影本發票") %>";
                }
                if (DocumentTypevalue == '9') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_9","投資抵減") %>";
                }
                if (DocumentTypevalue == '10') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_10","稅務文件") %>";
                }
                if (DocumentTypevalue == '13') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_13","行政庶務性非業務性質合約") %>";
                }
                if (DocumentTypevalue == '14') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_14","其他(請說明)") %>";
                }
                if (DocumentTypevalue == '15') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_15","產品物質保證")%>";
                }
                if (DocumentTypevalue == '16') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_16","職業安全類文件")%>";
                }
                if (DocumentTypevalue == '17') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_17","銀行往來-財會人員專用") %>";
                }
                if (DocumentTypevalue == 'Z.0') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_Z.0","非合約")%>";
                }
                if (DocumentTypevalue == 'Z.1') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_Z.1","合約簽訂")%>";
                }
                if (DocumentTypevalue == 'Z.2') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_Z.2","背書保證合約")%>";
                }
                if (DocumentTypevalue == 'Z.3') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_Z.3","財會稅務-一般文件")%>";
                }
                if (DocumentTypevalue == 'Z.4') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_Z.4","財會稅務 - 本票及匯票退回申請")%>";
                }
                if (DocumentTypevalue == 'Z.5') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_Z.5","財會稅務 - 開具外經證相關文件")%>";
                }
                if (DocumentTypevalue == 'Z.6') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_Z.6","財會稅務 - 項目登記、發票開立相關文件")%>";
                }
                if (DocumentTypevalue == 'Z.7') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_Z.7","銀行往來用")%>";
                }
                if (DocumentTypevalue == 'Z.8') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_Z.8","登錄註冊用")%>";
                }
                if (DocumentTypevalue == 'Z.9') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_Z.9","進出口報關用")%>";
                }
                if (DocumentTypevalue == 'Z.10') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_Z.10","對外行文用")%>";
                }
                if (DocumentTypevalue == 'Z.11') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_Z.11","人事 - 勞動合同")%>";
                }
                if (DocumentTypevalue == 'Z.12') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_Z.12","採購 - 採購單或採購合同")%>";
                }
                if (DocumentTypevalue == 'Z.13') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_Z.13","訴訟文書")%>";
                }
                if (DocumentTypevalue == 'Z.14') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_Z.14","銀行往來合同")%>";
                }
                if (DocumentTypevalue == 'v2.1.a') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_v2.1.a","法律檔合同、經銷代理合同")%>";
                }
                if (DocumentTypevalue == 'v2.1.b') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_v2.1.b","銀行往來合同")%>";
                }
                if (DocumentTypevalue == 'v2.1.c') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_v2.1.c","業務類合同RMB 100萬以上、非業務類合同RMB 20萬以上")%>";
                }
                if (DocumentTypevalue == 'v2.1.d') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_v2.1.d","業務類合同RMB 100萬（含）以下、非業務類合同RMB 20萬（含）以下")%>";
                }
                if (DocumentTypevalue == 'v2.1.e') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_v2.1.e","非業務類合同RMB 1萬（含）以下")%>";
                }
                if (DocumentTypevalue == 'v2.1.f') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_v2.1.f","關係企業間背書保證")%>";
                }
                if (DocumentTypevalue == 'v2.2') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_v2.2","登錄註冊")%>";
                }
                if (DocumentTypevalue == 'v2.3') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_v2.3","財務稅務、對外行文")%>";
                }
                if (DocumentTypevalue == 'v2.4') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_v2.4","外匯收入確認書")%>";
                }
                if (DocumentTypevalue == 'v2.5') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_v2.5","報關文件")%>";
                }
                if (DocumentTypevalue == 'v2.6') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_v2.6","報關報檢委託書")%>";
                }
                if (DocumentTypevalue == 'v2.7') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_v2.7","訴訟文書")%>";
                }
                if (DocumentTypevalue == 'v2.8') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_v2.8","財產出售及報廢")%>";
                }
                if (DocumentTypevalue == 'v2.9') {
                    Multilingual = "<%= PageLangs.Get("eform010_DocumentType_v2.9","人事管理")%>";
                }
                
                return Multilingual;
            }

            function SealUseMethodMultilingual(SealUseMethodvalue) {

                var Multilingual = '';

                if (SealUseMethodvalue == '1') {
                    Multilingual = "<%= PageLangs.Get("eform010_validate_SealUseMethod_1","社內用印") %>";
                }

                if (SealUseMethodvalue == '2') {
                    Multilingual = "<%= PageLangs.Get("eform010_validate_SealUseMethod_2","社外借出") %>";
                }
                return Multilingual;
            }
         

           
        </script>
    </form>
</body>
</html>
