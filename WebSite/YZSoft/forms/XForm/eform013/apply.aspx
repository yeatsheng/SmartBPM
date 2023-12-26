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
        uceFormHeader.FormName = PageLangs.Get("eform013_FormName", "文件申請表");

        var masterTable = "FRM013";
        var d1Table = "FRM013_D1";
        var srv = new FRM013Service(_dbSrv);
        #region BPM綁定主表資料欄位
        txtDocumentName.XDataBind = txtDocumentName.GetBPMBindingString(masterTable);
        dtpReleaseDate.XDataBind = dtpReleaseDate.GetBPMBindingString(masterTable);
        txtDocumentNo.XDataBind = txtDocumentNo.GetBPMBindingString(masterTable);
        dtpBeforeModifyDate.XDataBind = dtpBeforeModifyDate.GetBPMBindingString(masterTable);
        txtVersion.XDataBind = txtVersion.GetBPMBindingString(masterTable);
        rdoApplyItem.XDataBind = rdoApplyItem.GetBPMBindingString(masterTable); 
        rdoDirectors.XDataBind = rdoDirectors.GetBPMBindingString(masterTable);
        rdoeKMDirectory.XDataBind = rdoeKMDirectory.GetBPMBindingString(masterTable);
        txtApplyReason.XDataBind = txtApplyReason.GetBPMBindingString(masterTable);
        txtModifyDescription.XDataBind = txtModifyDescription.GetBPMBindingString(masterTable);
        txtTotalPageNumber.XDataBind = txtTotalPageNumber.GetBPMBindingString(masterTable);

        dtpReleaseDate.Enabled = false;
        txtDocumentNo.Enabled = false;
        dtpBeforeModifyDate.Enabled = false;
        txtVersion.Enabled = false;

        #endregion

        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);

        xgdSN.XDataBind = xgdSN.GetBPMBindingString(d1Table);
        txtModifyContent.XDataBind = txtModifyContent.GetBPMBindingString(d1Table);
        txtBeforeModifyContent.XDataBind = txtBeforeModifyContent.GetBPMBindingString(d1Table);
        txtModifyDescriptionD.XDataBind = txtModifyDescriptionD.GetBPMBindingString(d1Table);
        txtModifyPage.XDataBind = txtModifyPage.GetBPMBindingString(d1Table);

        #endregion

        hfJsonFormData.Value = GetJsonFormData<Form013Data>();
        uceFormFileUpload.UnderHint = "制定請附辦法全文檔案，修訂請附辦法全文檔案及修訂對照表檔案。";
        #region 設定控件資料變動時所觸發的事件
        rdoApplyItem.HiddenExpress = string.Format("javascript('rdoApplyItemchange',{0})", rdoApplyItem.XDataBind);
        #endregion

    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713002">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js?2022110801"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js?2022110801"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform013.js?20221228"></script>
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
          <h2></h2>       
  <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                           
                             <%= PageLangs.Get("eform013_DocumentName","文件名稱") %>
                        </div>
                        <div class="col-4 ContentB">
                           <aspxform:XTextBox ID="txtDocumentName" style="height:130px;" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" Rows="5"></aspxform:XTextBox>
                           
                        </div>
        

       <div class="col-6">
                         <div class="row TBborder">
                             <div class="col-2 Title bg-gray">           
                            <%= PageLangs.Get("eform013_ReleaseDate","最新發行日期") %>
                        </div>
                             <div class="col-4">
                                 <div class="row TBborder" style="padding:2px;">                           
                                 <aspxform:XDateTimePicker ID="dtpReleaseDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                </div>
                                 <div class="">                                 
                                      <%= PageLangs.Get("eform013_documentmanagement","(由文管填寫)") %>
                                 </div>
                        </div>
                         <div class="col-3 Title bg-gray">                         
                            <%= PageLangs.Get("eform013_DocumentNo","文件編號") %>
                        </div>
                             <div class="col-3">
                                 <div class="row TBborder" style="padding:2px;">
                           <aspxform:XTextBox ID="txtDocumentNo" style="height:30px" runat="server" CssClass="w-100" TextMode="SingleLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                     </div>
                                 <div class="">                           
                                     <%= PageLangs.Get("eform013_documentmanagement","(由文管填寫)") %>
                                     </div>
                        </div>
                             
                             </div>
                          <div class="row TBborder">
                               <div class="col-2 Title bg-gray">                          
                            <%= PageLangs.Get("eform013_BeforeModifyDate","前次修訂日期") %>
                        </div>
                             <div class="col-4">
                                 <div class="row TBborder" style="padding:2px;">                           
                                     <aspxform:XDateTimePicker ID="dtpBeforeModifyDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            </div>
                                   <div class="">                            
                                       <%= PageLangs.Get("eform013_documentmanagement","(由文管填寫)") %>
                                     </div>
                        </div>
                         <div class="col-3 Title bg-gray">                            
                            <%= PageLangs.Get("eform013_Version","版次") %>
                        </div>
                             <div class="col-3">
                                 <div class="row TBborder" style="padding:2px;">
                           <aspxform:XTextBox ID="txtVersion" style="height:30px" runat="server" CssClass="w-100" TextMode="SingleLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                                 <div class="">                           
                                     <%= PageLangs.Get("eform013_documentmanagement","(由文管填寫)") %>
                                     </div>
                        </div>
                             
                             </div>
                        </div>
                    </div>
                    <div class="row TBborder">
  <div class="col-2 Title bg-gray">
                                                     
                            <%= PageLangs.Get("eform013_ApplyItem","申請事項") %>
                        </div>
                    <div class="col-4 ContentB BrText bg_yellw AlignL">
                            <div class="col-12 tr-box">
                                                                                                 
                                    <aspxform:XRadioButtonList id="rdoApplyItem" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="New">制定</asp:ListItem>
                                    <asp:ListItem Selected="True" Value="Modify">修訂</asp:ListItem>
                                    <asp:ListItem Value ="Delete">廢除</asp:ListItem>
                                
                                </aspxform:XRadioButtonList>
                               
                                
                            </div>
                          
                        </div>
                         <div class="col-6 ContentB">
                            
                             <div style="text-align:left;padding:5px">
                             <%= PageLangs.Get("eform013_Approach","本辦法制修是否需呈報【董事會】通過") %>
                                </div> 
                           
                               <aspxform:XRadioButtonList id="rdoDirectors" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y">是</asp:ListItem>
                                    <asp:ListItem Selected="True" Value="N">否</asp:ListItem>
                                   
                                
                                </aspxform:XRadioButtonList>
                              
                             </div>                         
                        </div>

                     <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                           
                            <%= PageLangs.Get("eform013_ApplyReason","申請理由") %>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtApplyReason" style="height:120px" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" Rows="5"></aspxform:XTextBox>
                            </div>
                         </div>

                    <div class="row TBborder">
  <div class="col-2 Title bg-gray">
                                                     
                            <%= PageLangs.Get("eform013_eKMDirectory","文件在eKM平台目錄") %>
                        </div>
                    <div class="col-4 ContentB BrText bg_yellw AlignL">
                            <div class="col-12 tr-box">
                                                                                                 
                                    <aspxform:XRadioButtonList id="rdoeKMDirectory" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Selected="True" Value="0">文件申請表所屬公司文件(原文件目錄)</asp:ListItem>
                                    <asp:ListItem Value="1">集團文件</asp:ListItem>
                                                                   
                                </aspxform:XRadioButtonList>
                               
                                
                            </div>
                          
                        </div>
                         <div class="col-6 ContentB">
                            
                             <div style="text-align:left;padding:5px">
                             <%= PageLangs.Get("eform013_Approach","本辦法制修是否需呈報【董事會】通過") %>
                                </div> 
                           
                               <aspxform:XRadioButtonList id="XRadioButtonList2" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y">是</asp:ListItem>
                                    <asp:ListItem Selected="True" Value="N">否</asp:ListItem>
                                   
                                
                                </aspxform:XRadioButtonList>
                              
                             </div>                         
                        </div>
                     <div class="row TBborder">
                        <div class="col-12 ContentB">
                            </div>
                        </div>
                    <div class="row TBborder">
                        <div class="col-12 Title bg-gray">
                           
                            <%= PageLangs.Get("eform013_ModifyDescription","主要修訂說明") %>
                            </div>
                        </div>
                    <div class="row TBborder">
                        <div class="col-12 ContentB">
                            <aspxform:XTextBox ID="txtModifyDescription" style="height:120px" runat="server" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" Rows="5"></aspxform:XTextBox>

                            </div>
                        </div>
                   
                    <div class="row TBborder" id="divAmendmentExplanation">
                        <div class="col-12 Title bg-gray">
                           
                            <%= PageLangs.Get("eform013_AmendmentExplanation","修正條文對照及說明") %>
                            </div>
                        </div>
                     
                     <div class="table-responsive-sm">
                        <div class="TBContent MB15">
                            <table class="table table-bordered" id="tableD1" runat="server">
                            <thead class="table-secondary">
                            </thead>
                            <tbody>
                            <tr class="bg-min-gray">                              
                                <td class="tg-0pky table-warning align-middle" style="width:6%"><%= PageLangs.Get("eform013_DocSeq","序號") %></td>
                                <td class="tg-0pky table-warning align-middle"><%= PageLangs.Get("eform013_ModifyContent","修正條文") %><br /><span class="font-red"><%= PageLangs.Get("eform013_AfterRevision","(修訂後)") %></span></td>
                                <td class="tg-0pky table-secondary align-middle"><span style="color:blue"><%= PageLangs.Get("eform013_BeforeModifyContent","現行條文") %></span><br /><span class="font-red"><%= PageLangs.Get("eform013_AfterRevision","(修訂前)") %></span></td>
                                <td class="tg-0pky table-danger align-middle"><%= PageLangs.Get("eform013_ModifyDescription","說明") %></td>
                                <td class="tg-0pky table-secondary text-sm-start align-middle" style="width:15%" colspan="2"><span style="color:blue"><%= PageLangs.Get("eform013_TotalPages","總頁數") %>  
                           <aspxform:XTextBox ID="txtTotalPageNumber" style="height:30px" runat="server" CssClass="w-30" TextMode="SingleLine" BorderColor="#DCDCDC" BackColor="White" BorderWidth="1"></aspxform:XTextBox> <br /><%= PageLangs.Get("eform013_ModifyPage","修訂頁次") %></span>(ex.13,17-19)</td>
                                
                            </tr>
                            <tr class="bg-white">                                
                              <td class="align-middle">
                                
                                    <aspxform:XGridLineNo ID="xgdSN" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                              </td>
                                <td>
                                    <aspxform:XTextBox ID="txtModifyContent" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" Height="150px" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td>
                                    <aspxform:XTextBox ID="txtBeforeModifyContent" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" Height="150px" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td>
                                    <aspxform:XTextBox ID="txtModifyDescriptionD" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" Height="150px" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td>
                                    <aspxform:XTextBox ID="txtModifyPage" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" Height="150px" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                <td class="text-start align-middle ">
                                    <button class="btn btn-secondary" type="button" onclick="delD1Row(this);" ><%= PageLangs.Get("eform013_delD1Rowtext","刪除") %></button>
                                </td>    
                            </tr>
                           
                            </tbody>
                            </table>
                        </div>
                    </div>
                    <tr class="bg-white text-center">
                               
                         <div class="row pt-2 pb-4" id ="divAddedRevisions" >
                        <div class="">
                            <button class="btn btn-secondary text-start" type="button" onclick="addD1Row();"><%= PageLangs.Get("eform013_AddedRevisions","新增修訂內容") %></button>
                        </div>
                    </div>
                        </tr>
                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>                  
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                    <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                    <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                    <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                    <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
                </div>
            </SECTION>
           
            <FOOTER>
            </FOOTER>
            <div>
                <input type="hidden" id="hfJsonFormData" runat="server">
                 <input type="hidden" id="hfBpStation" runat="server">
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
                    
                validateMsg = {
                    txtDocumentNameValue: '<%= PageLangs.Get("eform013_validate_DocumentName","文件名稱為必填!") %>',
                    txtReleaseDateValue: '<%= PageLangs.Get("eform013_validate_ReleaseDate","最新發行日期為必填!") %>',
                    txtDocumentNoValue: '<%= PageLangs.Get("eform013_validate_DocumentNo","文件編號為必填!") %>',
                    txtBeforeModifyDateValue: '<%= PageLangs.Get("eform013_validate_BeforeModifyDate","前次修訂日期為必填!") %>',
                    txtVersionValue: '<%= PageLangs.Get("eform013_validate_Version","版次為必填!") %>',
                    txtApplyItemValue: '<%= PageLangs.Get("eform013_validate_ApplyItem","申請事項為必填!") %>',
                    txtApplyReasonValue: '<%= PageLangs.Get("eform013_validate_ApplyReason","申請理由為必填!") %>',
                    txtModifyDescriptionValue: '<%= PageLangs.Get("eform013_validate_ModifyDescription","主要修訂說明為必填!") %>',
                    txtTotalPageNumberValue: '<%= PageLangs.Get("eform013_validate_TotalPageNumber","總頁數為必填!") %>',
                    txtBeforeModifyContentValue: '<%= PageLangs.Get("eform013_validate_BeforeModifyContent","現行條文為必填!") %>',
                    txtModifyDescriptionDValue: '<%= PageLangs.Get("eform013_validate_ModifyDescriptionD","說明為必填!") %>',
                    txtModifyPageValue: '<%= PageLangs.Get("eform013_validate_ModifyPage","修訂頁次為必填!") %>',
                    txtFormFileUploadValue: '<%= PageLangs.Get("eform013_validate_FormFileUpload","請附辦法全文檔案!") %>',
                    txtFormFileUploadAllValue: '<%= PageLangs.Get("eform013_validate_FormFileUploadAll","請附辦法全文檔案及修訂對照表檔案!") %>',
                    txtSerialNumberValue: '<%= PageLangs.Get("eform013_validate_SerialNumber","序號:") %>',
                };
            
            $(document).ready(function () {
             
                TOPCO.FnBeforeDraft = function (data) {
                    
                    return DoTransaction(data);
                }

                TOPCO.FnBeforeSubmit = function (data) {
                    
                    return DoTransaction(data);
                }
            });
            TOPCO.FnsReady.push(function () {

                TOPCO.lockRejectForm();
            });

		
        </script>
    </form>
</body>
</html>
