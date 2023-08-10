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
        uctApproveType.CoCode = LoginUser.CoCode;
        uctApproveType.DeptNo = LoginUser.UserDeptNo;
        uctApproveType.EmpNo = LoginUser.UserID;
        if (!uctApproveType.HasApproveType())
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
        //attBothScanDoc.XDataBind = attBothScanDoc.GetBPMBindingString(masterTable);
        uceBothScanDoc.XDataBind = uceBothScanDoc.GetBPMBindingString(masterTable, colName: "BothScanDoc");
        uceBothScanDoc.LabelName = PageLangs.Get("eform010_BothScanDoc", "雙方用印後文件掃描檔上傳");
        #endregion

        hidSealType.Express = string.Format("javascript('SealTypeChange',{0})", ddlSealTypeId.XDataBind);
        hidSealType.HiddenExpress = string.Format("javascript('SealTypeChange',{0})", ddlSealTypeId.XDataBind);
        hidDocumentType.Express = string.Format("javascript('DocumentTypeChange',{0})", ddlDocumentTypeId.XDataBind);
        hidDocumentType.HiddenExpress = string.Format("javascript('DocumentTypeChange',{0})", ddlDocumentTypeId.XDataBind);

        //chkReturnOriginalContractIdItem2.Express = string.Format("javascript('OriginalContractChange',{0})", chkReturnOriginalContractIdItem2.XDataBind);
        //chkReturnOriginalContractIdItem2.HiddenExpress = string.Format("javascript('OriginalContractChange',{0})", chkReturnOriginalContractIdItem2.XDataBind);
        hidSealUseMethod.Express = string.Format("javascript('SealUseMethodChange',{0})", rdoSealUseMethodId.XDataBind);
        hidSealUseMethod.HiddenExpress = string.Format("javascript('SealUseMethodChange',{0})", rdoSealUseMethodId.XDataBind);
        chkIsAddOtherSeal.HiddenExpress = string.Format("javascript('IsAddOtherSeal',{0})", chkIsAddOtherSeal.XDataBind);
        
        //string fileLink = string.Format("<a href=https://www.google.com/ target=blank>{1}</a>", "", "tttt");
        //linkContractCode.Text = "測試";
        //linkContractCode.
        hidBpStation.Value = GetBPstation();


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

        ddlSealTypeId.DataSource = srv.GetSealType(LoginUser.CoCode,LoginUser.UserDeptNo);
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
    <script src="../../scripts/eForm/eform010.js?202305169"></script>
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
                                <aspxform:XCheckBox ID="chkIsGroupProject" runat="server" class="form-check-input" type="checkbox" checkedValue="1"  Text=""/>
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
                           
                            <%= PageLangs.Get("eform010_SealType_OtherDesc","其它用印種類說明") %>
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
                                <%= PageLangs.Get("eform010_chkIsAddInvoiceSeal_1","加簽發票章") %>
                             </div>
                             <div class="col-10 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkIsAddOtherSeal" runat="server" class="form-check-input" type="checkbox" checkedValue="Y"  Text=" "/>
                                 <%= PageLangs.Get("eform010_chkIsAddInvoiceSeal_2","加簽其他章(請說明)") %>
                            </div>
                        </div>                                     
                    </div>
          
                    <div class="row TBborder" id="divAddOtherSealDesc" style="display:none">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_AddOtherSealDesc", "加蓋其他章種類說明")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                            <div class="col-10 tr-box AlignL">                              
                                <aspxform:XTextBox ID="txtAddOtherSealDesc" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                             </div>                     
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
                         <div class="col-10 ContentB BrText AlignL">
                            <div class="col-10 tr-box AlignL">                              
                                <aspxform:XTextBox ID="txtDocumentType_OtherDesc" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                             </div>                     
                        </div>                                     
                    </div>

                    <div class="row TBborder" id="divContractCode">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_ContractCode", "合約案號")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                            <div class="col-10 tr-box AlignL">                                                                                                                      
                               <aspxform:XHyperLink ID="linkContractCode" runat="server" Target="_blank"></aspxform:XHyperLink>
                                <aspxform:XTextBox ID="hidContractCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                             </div>                     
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
                                                     
                            <%= PageLangs.Get("eform010_SealUseMethod","用印方式") %>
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
                           
                            <%= PageLangs.Get("eform010_CustomerName","客戶名稱") %>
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
                           
                            <%= PageLangs.Get("eform010_InvoiceNo","發票號碼") %>
                        </div>
                        <div class="col-10 ContentB">                            
                            <aspxform:XTextBox ID="txtInvoiceNo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                         </div>
                    
                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                           
                            <%= PageLangs.Get("eform010_Gist","主旨") %>
                        </div>
                        <div class="col-10 ContentB">                            
                            <aspxform:XTextBox ID="txtGist" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                         </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("eform010_Description", "說明")%>
                        </div>
                        <div class="col-10 ContentB">
                           <aspxform:XTextBox ID="txtDescription" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <br />

                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server" IsShowUploader="true"></uc3:uceFormFileUpload>
                    <uc3:uceFormFileUpload id="uceBothScanDoc" runat="server" IsShowUploader="true"></uc3:uceFormFileUpload>
                    <%--<div class="row TBborder" id="divBothScanDoc">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("eform010_BothScanDoc", "雙方用印後文件掃描檔上傳")%>
                        </div>
                        <div class="col-10 ContentB">
                           <aspxform:XAttachments ID="attBothScanDoc" runat="server" FileTypes='*.doc;*.docx;*.xls;*.xlsx;*.ppt;*.pptx;*.pdf;*.png;*.jpg;*.jpeg;*.gif' FileTypesDescription='Word,Excel,Pdf,PPT' Width='100%' />
                        </div>
                    </div>--%>
                  
                    
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" IsShowOptionFiles="true" AfterShowUpFiles="afterShowUpFiles" OnClientSelectedValueChanged="formSelectedValueChanged"></uc3:ucUsereFormHistory>
                    <div id="divFirstCaption" runat="server">
                    <p class="ListText font-red" style="color:red" >
                            <%=PageLangs.Get("EForm010_ApplyFirstCaption_0", "1.用印申請流程回到發起人後，請按「送件」至下一節點：印章保管人。並準備欲用印文件，至印章保管人處用印。無須印出【用印申請單】。")%>
                        </p>
                              <p class="ListText font-red" style="color:red">
                            <%=PageLangs.Get("EForm010_ApplyFirstCaption_1", "2.若欲用印文件與原用印申請說明不符，印章保管人將回退此流程，請發起人重起簽核流程。")%>                            
                        </p>
                             <p class="ListText font-red" style="color:red">                      
                            <%=PageLangs.Get("EForm010_ApplyFirstCaption_2", "3.管理規章第八章第五項<a href='http://eip.topco-global.com/tw/Pages/KM.aspx' target='_blank'>「印章管理」</a>，請直接點選該連結路徑：eKM>規章制度>高科技>崇越科技>經營管理>管理規章")%>
                        </p>
                              <p class="ListText font-red" style="color:red">
                            <%=PageLangs.Get("EForm010_ApplyFirstCaption_3", "4.<a href='http://eip.topco-global.com/tw/Pages/KM.aspx' target='_blank'>用印暨工程專用章刻製說明</a>，請直接點選該連結路徑：文件中心>崇越科技>稽核室公告>公告說明>用印暨工程專用章刻製說明")%>
                        </p>
                              <p class="ListText font-red" style="color:red">
                            <%=PageLangs.Get("EForm010_ApplyFirstCaption_4", "5.若申請人部門與用印文件所屬部門不同時，請會簽「用印文件所屬部門主管」，謝謝。")%>
                        </p>
                    </div>
                    <div id="divSecondCaption" runat="server">
                    <p class="ListText font-red" style="color:red" >
                            <%=PageLangs.Get("EForm010_Secondcaption_0", "請慎選文件性質，避免誤選重送致延誤用印行程")%>
                        </p>
                              <p class="ListText font-red" style="color:red">
                            <%=PageLangs.Get("EForm010_Secondcaption_1", "1.大額行政合同：超過20萬人民幣。大額業務合同：超過100萬人民幣。")%>                            
                        </p>
                             <p class="ListText font-red" style="color:red">                      
                            <%=PageLangs.Get("EForm010_Secondcaption_2", "2.當銀行往來，需會簽總公司財務主管。")%>
                        </p>
                              <p class="ListText font-red" style="color:red">
                            <%=PageLangs.Get("EForm010_Secondcaption_3", "3.若申請人部門與用印文件所屬部門不同時，請會簽「用印文件所屬部門主管」，謝謝。")%>
                        </p>
                             
                    </div>   
                    <%--<uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" IsShowOptionFiles='<%# Convert.ToBoolean(hidShowOptionCtrl.Value) %>' AfterShowUpFiles="afterShowUpFiles"></uc3:ucUsereFormHistory>--%>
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
           // alert('test');

            //document.getElementById('ucUsereFormHistory_atcAttachForm_txt_Text').addEventListener('change', function () {
            //    debugger
            //    var newValue = this.value;
            //   // var oldValue = this.oldValue;
            //    alert(newValue);
            //   // alert(oldValue);
            //});
//            $('#span_ucUsereFormHistory_atcAttachForm_txt_Text').on('change', function () {

//                var atcAttachForm = $('#ucUsereFormHistory_atcAttachForm_txt_Value').val();
//                var atcAttachFormtext = $('#ucUsereFormHistory_atcAttachForm_txt_Text').val();
//                var atcAttachFormtext = $('#span_ucUsereFormHistory_atcAttachForm_txt_Text').val();
                

//                alert(atcAttachForm);
//                alert(atcAttachFormtext);
//                alert(atcAttachFormtext);
//});
            
            //alert('test');

            //$('#ucUsereFormHistory_atcAttachForm_txt_Text').on('change', function () {

            //    var atcAttachForm = $('#ucUsereFormHistory_atcAttachForm_txt_Value').val();

            //    alert(atcAttachForm);
            //});
            return DoTransaction(data);
        });

            validateMsg = {
                uctApproveTypeValue: '<%= PageLangs.Get("eform010_validate_uctApproveType","請選擇簽核類別！") %>',
                uctProjValue: '<%= PageLangs.Get("eform010_validate_uctProj","請選擇專案案號！") %>',
                ddlApplyTypeValue: '<%= PageLangs.Get("eform010_validate_ddlApplyType","類別為必填！") %>',
                ContractUsageCountValue: '<%= PageLangs.Get("eform010_validate_ContractUsageCount","合約撰擬審閱單只能用一次!") %>',
                ChecklatestContractValue: '<%= PageLangs.Get("eform010_validate_ChecklatestContract","該合約案號已有新歸檔的合約撰擬審閱單!") %>',
                SealUseMethodValue1: '<%= PageLangs.Get("eform010_validate_SealUseMethod_1","社內用印") %>',
                SealUseMethodValue2: '<%= PageLangs.Get("eform010_validate_SealUseMethod_2","社外借出") %>',
                NoContractNumValue: '<%= PageLangs.Get("eform010_validate_NoContractNum","此附加表單沒有合約案號!") %>',
                AttachInValue: '<%= PageLangs.Get("eform010_validate_AttachIn","所選的附加表單檔案已經帶入!") %>',
                OriginalContractValue1: '<%= PageLangs.Get("eform010_validate_OriginalContract_1","掃描檔上傳本表單;") %>',
                OriginalContractValue2: '<%= PageLangs.Get("eform010_validate_OriginalContract_2","正本繳回法務室;") %>',
                BorrowDateValue: '<%= PageLangs.Get("eform010_validate_BorrowDate","請填寫借出日期!") %>',
                ExpectedReturnDateValue: '<%= PageLangs.Get("eform010_validate_ExpectedReturnDate","請填寫預計歸還日!") %>',
                CustomerNameValue: '<%= PageLangs.Get("eform010_validate_CustomerName","請填寫客戶名稱!") %>',
                InvoiceDateValue: '<%= PageLangs.Get("eform010_validate_InvoiceDate","請填寫發票日期!") %>',
                InvoiceNoValue: '<%= PageLangs.Get("eform010_validate_InvoiceNo","請填寫發票號碼!") %>',
                GistValue: '<%= PageLangs.Get("eform010_validate_Gist","請填寫主旨!") %>',
                SealType_OtherDescValue: '<%= PageLangs.Get("eform010_validate_SealType_OtherDesc","請填寫其它用印種類說明!") %>',
                AddOtherSealDescValue: '<%= PageLangs.Get("eform010_validate_AddOtherSealDesc","請填寫加蓋其他章種類說明!") %>',
                CompareDatesValue: '<%= PageLangs.Get("eform010_validate_CompareDates","預計歸還日不能早於借出日期！") %>',
                PromptInfValue: '<%= PageLangs.Get("eform010_validate_PromptInf_1","附件表單為合約撰擬審閱單時，文件性質必須為【合約簽訂、背書保證合約、行政庶務性非業務性質合約 或 「合約、法律文件/業務類合同或協議/關係企業間背書保證」】!") %>',
                PromptInfValue2: '<%= PageLangs.Get("eform010_validate_PromptInf_2","文件性質選擇【合約簽訂、背書保證合約、行政庶務性非業務性質合約 或 「合約、法律文件/業務類合同或協議/關係企業間背書保證」】時，應附加合約撰擬及審閱單，才能送件!") %>',
                NoAdditionalValue: '<%= PageLangs.Get("eform010_validate_NoAdditional","無上傳附加檔案，該合約撰擬及審閱單不能申請用印！") %>',
                EGContractValue: '<%= PageLangs.Get("eform010_validate_EGContract","文件性質選擇背書保證合約時，用印種類須選擇公章或法人章！") %>',
                ConFirmContractValue: '<%= PageLangs.Get("eform010_validate_ConFirmContract","若您申請用途為合約、登錄或財務印鑑，文件性質請選擇合約簽訂、非合約文件-董事長核准、銀行往來或背書保證合約!") %>',
                SelectCoSignValue: '<%= PageLangs.Get("eform010_validate_SelectCoSign","請選擇會簽人員！") %>',
            };
        
            document.addEventListener('DOMContentLoaded', function () {
                var target = document.getElementById('ucUsereFormHistory_atcAttachForm_txt_Value');
                
                if (target) {
                        var targetresult = '';
                    var observer = new MutationObserver(function (mutations) {
                        mutations.forEach(function (mutation) {

                            var atcAttachForm = $('#ucUsereFormHistory_atcAttachForm_txt_Value').val();
                                                      
                            if (atcAttachForm != "" && atcAttachForm != undefined) {

                                var coCode = YZSoft.LoginUser.CoCode;
                                var ContractCodeJS = '';
                                var ContractuseTimes = '';
                                var ChecklatestContract = '';

                                if (coCode != "" && coCode != undefined) {

                                    $.ajax({
                                        type: 'Get',
                                        url: '../../Handlers/eForm010.ashx?method=CountContractUse&cocode=' + coCode + '&FormInstID=' + atcAttachForm,
                                        async: false,
                                        success: function (result) {
                                            var data = JSON.parse(result);
                                            ContractuseTimes = data;
                                            return data.success;
                                        },
                                        error: function (jqXHR, textStatus, errorThrown) {
                                        }
                                    });
                                   

                                    $.ajax({
                                        type: 'Get',
                                        url: '../../Handlers/eForm010.ashx?method=ChecklatestContract&cocode=' + coCode + '&FormInstID=' + atcAttachForm + '&ContractCode=' + ContractCodeJS,
                                        async: false,
                                        success: function (result) {
                                            var data = JSON.parse(result);
                                            ChecklatestContract = data;
                                            return data.success;
                                        },
                                        error: function (jqXHR, textStatus, errorThrown) {
                                        }
                                    });
                                }

                                ContractCodeJS = $('#hidContractCode input').val();
                                if (ContractCodeJS != '') {

                                    if (parseInt(ContractuseTimes) > 0) {

                                        alert(validateMsg['ContractUsageCountValue'] + '\n');
                                    }
                                    else {

                                        if (ChecklatestContract != "" && ChecklatestContract != undefined) {

                                            var firstLetter = atcAttachForm.charAt(0); // 取得第一個字母

                                            var isEnglishLetter = /^[A-Za-z]/.test(firstLetter);

                                            if (isEnglishLetter) {
                                                var result = atcAttachForm.replace(/^[^.]*\./, '');
                                                targetresult = result.substring(0, 3);

                                            } else {
                                                targetresult = atcAttachForm.substring(0, 3); // 如果第一碼不是英文，則取前三個字元

                                            }

                                            if (targetresult == '106' && ContractCodeJS != '' && ContractCodeJS != undefined) {
                                                if (ContractuseTimes == '') { ContractuseTimes = '0' };
                                                debugger
                                                $('#divContractCode').show();
                                                document.getElementById('linkContractCode').querySelector('.yz-xform-field-hyperlink').innerText = ContractCodeJS + '[' + ContractuseTimes + ']';
                                                
                                                var link = document.getElementsByClassName('yz-xform-field-hyperlink')[0];
                                                link.removeAttribute('disabled');
                                                var PreSiteURL = '<%= System.Configuration.ConfigurationManager.AppSettings["PreSiteURL"] %>';
                                                if (PreSiteURL != "" && PreSiteURL != undefined) {
                                                    ////link.href = PreSiteURL + '/TopcoContract2/post.Gate.wgx?plugin=Topco.Contract.ContractEdit,Topco.Contract&cocode=A&qsCocode=J10&qsCode=2023020901';//測試
                                                    link.href = PreSiteURL + '/TopcoContract2/post.Gate.wgx?plugin=Topco.Contract.ContractEdit,Topco.Contract&cocode=A&qsCocode=' + coCode + '&qsCode=' + ContractCodeJS;
                                                }
                                            }
                                            else {

                                                $('#divContractCode').hide();
                                            }
                                        } else {

                                            alert(validateMsg['ChecklatestContractValue'] + '\n');

                                        }
                                    }
                                }
                                else {
                                                                     
                                }
                            }
                            else {

                                $('#divContractCode').hide();
                            }
                            });
                        });
                    
                                 
                        observer.observe(target, { attributes: true, childList: true, characterData: true });
                    
                } else {
                    console.error('Cannot find the target element.');
                }
            });
         
            //document.getElementById('chkROCIdItem1').addEventListener('change', function () {
            //    if (this.checked) {
            //        // Checkbox is checked..
            //        $('#hidReturnOriginalContractId input').val('1');
                   
            //        alert('test');
            //    } else {
            //        // Checkbox is not checked..
            //    }
            //});
        </script>
    </form>
</body>
</html>
