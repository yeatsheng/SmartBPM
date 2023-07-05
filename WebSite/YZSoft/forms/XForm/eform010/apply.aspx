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
        chkOrigDoc.XDataBind = chkOrigDoc.GetBPMBindingString(masterTable);
        rdoSealUseMethodId.XDataBind = rdoSealUseMethodId.GetBPMBindingString(masterTable);
        hidSealUseMethod.XDataBind = hidSealUseMethod.GetBPMBindingString(masterTable);               
        #endregion

        hidSealType.Express = string.Format("javascript('SealTypeChange',{0})", ddlSealTypeId.XDataBind);
        hidSealType.HiddenExpress = string.Format("javascript('SealTypeChange',{0})", ddlSealTypeId.XDataBind);
        hidDocumentType.Express = string.Format("javascript('DocumentTypeChange',{0})", ddlDocumentTypeId.XDataBind);
        hidDocumentType.HiddenExpress = string.Format("javascript('DocumentTypeChange',{0})", ddlDocumentTypeId.XDataBind);
        hidSealUseMethod.Express = string.Format("javascript('SealUseMethodChange',{0})", rdoSealUseMethodId.XDataBind);
        hidSealUseMethod.HiddenExpress = string.Format("javascript('SealUseMethodChange',{0})", rdoSealUseMethodId.XDataBind);

        //string fileLink = string.Format("<a href=https://www.google.com/ target=blank>{1}</a>", "", "tttt");
        //linkContractCode.Text = "測試";
        //linkContractCode.

        Bind(srv);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM010Service srv)
    {

        ddlSealTypeId.DataSource = srv.GetSealType(LoginUser.CoCode);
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
    <script src="../../scripts/eForm/eform010.js?202305162"></script>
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
                                <aspxform:XCheckBox ID="chkIsGroupProject" runat="server" class="form-check-input" type="checkbox" checkedValue="1"  Text="集團專案"/>
                             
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

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_IsGroupProject", "加簽章")%>
                        </div>
                         <div class="col-10 ContentB BrText AlignL">
                            <div class="col-10 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkIsAddInvoiceSeal" runat="server" class="form-check-input" type="checkbox" checkedValue="1"  Text="加簽發票章"/>
                             </div>
                             <div class="col-10 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkIsAddOtherSeal" runat="server" class="form-check-input" type="checkbox" checkedValue="1"  Text="加簽其他章(請說明)"/>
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
                               <aspxform:XTextBox ID="txtDocumentType_OtherDesc" style="height:30px" runat="server" CssClass="w-100" TextMode="SingleLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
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

                     <div class="row TBborder" style="display:none" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm010_OrigDoc", "正本繳回歸檔")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XCheckBox ID="chkOrigDoc" runat="server" checkedValue="1" class="form-check-input" />
                               
                            </div>
                        </div>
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
                               <aspxform:XTextBox ID="hidSealUseMethod" runat="server" HiddenInput="true"></aspxform:XTextBox>                            
                            </div>                         
                        </div>                                             
                        </div>


                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                    <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" IsShowOptionFiles="true" AfterShowUpFiles="afterShowUpFiles" OnClientSelectedValueChanged="formSelectedValueChanged"></uc3:ucUsereFormHistory>
                    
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
                <asp:HiddenField ID="hidShowOptionCtrl" runat="server" Value="true" />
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
                <%-- txtTopicValue: '<%= PageLangs.Get("eform005_validate_txtTopic","主旨為必填！") %>',
                 txtContextValue: '<%= PageLangs.Get("eform005_validate_txtContext","說明為必填！") %>',
                rblIsReportToChairmanValue: '<%= PageLangs.Get("eform005_validate_rblIsReportToChairman","上呈集團董事長為必填！") %>',
                CosignUserIndexOfValue: '<%= PageLangs.Get("eform005_validate_CosignUserIndexOf","會簽人員請勿填寫階層主管,以免重複簽核!") %>',
                ApplyType_3: '<%= PageLangs.Get("eform005_validate_applytype_3","類別為\"組織異動\"，請上傳相關附加檔案，謝謝!") %>',
                 ApplyType_4: '<%= PageLangs.Get("eform005_validate_applytype_4","類別為\"職務授權及代理人辦法\"，請上傳相關附加檔案，謝謝!") %>',--%>
            };
           //SealUseMethod
            document.addEventListener('DOMContentLoaded', function () {
                var target = document.getElementById('ucUsereFormHistory_atcAttachForm_txt_Value');
                
                if (target) {
                        var targetresult = '';
                    var observer = new MutationObserver(function (mutations) {
                        mutations.forEach(function (mutation) {

                            //alert('test');
                            var atcAttachForm = $('#ucUsereFormHistory_atcAttachForm_txt_Value').val();
                            
                            // target = 'A.106.23.1234';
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
                                        url: '../../Handlers/eForm010.ashx?method=GetContractCode&cocode=' + coCode + '&FormInstID=' + atcAttachForm,
                                        async: false,
                                        success: function (result) {
                                            var data = JSON.parse(result);
                                            ContractCodeJS = data;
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
                                                $('#hidContractCode input').val(ContractCodeJS)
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
                                    alert('沒有合約案號');
                                    document.getElementById('hidShowOptionCtrl').value = 'true';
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

           
        </script>
    </form>
</body>
</html>
