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
        var masterTable = "FRM206";
       

        uceFormHeader.FormName = PageLangs.Get("eform206_FormName", "B2G資訊申報簽呈");
        lblNoticeImportantTitle.Text = PageLangs.Get("eform206_Product", "作業類型");
        lblInternalLoginTitle.Text = PageLangs.Get("eform206_Product", "登入方式");
        lblNoticeDateTitle.Text = PageLangs.Get("eform206_Product", "申報日期");
        lblTopicTitle.Text = PageLangs.Get("eform206_Product", "主旨");
        lblPlatNameTitle.Text = PageLangs.Get("eform206_Product", "申報平台名稱");
        lblPlatSiteTitle.Text=PageLangs.Get("eform206_Product", "申報平台網址");
        lblNoticeListTitle.Text=PageLangs.Get("eform206_Product", "說明");
        lblNoticeDateNote1.Text=PageLangs.Get("eform206_Product", "應於");
        lblNoticeDateNote2.Text=PageLangs.Get("eform206_Product", "前申報");
        lblNoticeListNote1.Text=PageLangs.Get("eform206_Product", "1.選擇『內部授權』，應增加說明：被授權人、授權範圍。");
        lblNoticeListNote2.Text=PageLangs.Get("eform206_Product", "2.對外申報者，應檢附擬上傳資訊，及呈現於申報平台之畫面。");

        ddlNoticeImportant.Items.Add(new ListItem("", "-1"));
        ddlNoticeImportant.Items.Add(new ListItem(PageLangs.Get(string.Format("eform206_ddlNoticeImportant_{0}", "1"), "對外申報"), "1"));
        ddlNoticeImportant.Items.Add(new ListItem(PageLangs.Get(string.Format("eform206_ddlNoticeImportant_{0}", "2"), "內部授權"), "2"));

       // chlInternalLoginlist.Items.Add(new ListItem(PageLangs.Get(string.Format("eform206_ddlNoticeImportant_{0}", "1"), "工商憑證"), "1"));
       // chlInternalLoginlist.Items.Add(new ListItem(PageLangs.Get(string.Format("eform206_ddlNoticeImportant_{0}", "2"), "自然人憑證"), "2"));
       // chlInternalLoginlist.Items.Add(new ListItem(PageLangs.Get(string.Format("eform206_ddlNoticeImportant_{0}", "3"), "無憑證，帳號/密碼登入"), "3"));
        chkInternalLogin1.Text=PageLangs.Get("eform206_FormName", "工商憑證");
        chkInternalLogin2.Text=PageLangs.Get("eform206_FormName", "自然人憑證");
        chkInternalLogin3.Text=PageLangs.Get("eform206_FormName", "無憑證，帳號/密碼登入");

        txtTopic.XDataBind = txtTopic.GetBPMBindingString(masterTable);
        txtPlatName.XDataBind = txtPlatName.GetBPMBindingString(masterTable);
        txtPlatSite.XDataBind = txtPlatSite.GetBPMBindingString(masterTable);
        txtNoticeList.XDataBind = txtNoticeList.GetBPMBindingString(masterTable);

        dtpNoticeDate.XDataBind = dtpNoticeDate.GetBPMBindingString(masterTable);
        ddlNoticeImportant.XDataBind = ddlNoticeImportant.GetBPMBindingString(masterTable);
        txtNoticeImportantName.XDataBind = txtNoticeImportantName.GetBPMBindingString(masterTable);
        txtInternalLogin.XDataBind = txtInternalLogin.GetBPMBindingString(masterTable);
       // chlInternalLoginlist.XDataBind = chlInternalLoginlist.GetBPMBindingString(masterTable);
        chkInternalLogin1.XDataBind = chkInternalLogin1.GetBPMBindingString(masterTable);
        chkInternalLogin2.XDataBind = chkInternalLogin2.GetBPMBindingString(masterTable);
        chkInternalLogin3.XDataBind = chkInternalLogin3.GetBPMBindingString(masterTable);

        txtNoticeImportantName.Express = string.Format("javascript('NoticeImportantChange',{0})", ddlNoticeImportant.XDataBind);       
        //txtInternalLogin.Express = string.Format("javascript('InternalLoginChange',{0})", chlInternalLoginlist.XDataBind);
        //txtInternalLoginName.Express = string.Format("javascript('InternalLoginNameChange',{0})", chlInternalLoginlist.XDataBind);
        txtInternalLogin1.Express = string.Format("javascript('InternalLoginChange',{0})", chkInternalLogin1.XDataBind);
        txtInternalLogin2.Express = string.Format("javascript('InternalLoginChange',{0})", chkInternalLogin2.XDataBind);
        txtInternalLogin3.Express = string.Format("javascript('InternalLoginChange',{0})", chkInternalLogin3.XDataBind);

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
    <script src="../../scripts/eForm/eform206.js?223"></script>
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
                    <br />
                    <div class="mt=4">
                        <table class="table table-bordered ">
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <aspxform:XLabel ID="lblNoticeImportantTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <div class="col-5 ContentB">
                                    <aspxform:XDropDownList ID="ddlNoticeImportant" runat="server"></aspxform:XDropDownList>  
                                     
                                   </div>
                                    
                                    <aspxform:XTextBox ID="txtNoticeImportantName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                       
                                </td>
                            </tr>
                            <tr class="bg-white text-center" id="InternalLogin">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <aspxform:XLabel ID="lblInternalLoginTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                   <span class="datepicker-toggle">
                                   <aspxform:XCheckBox ID="chkInternalLogin1"  runat="server" />
                                       </span>&nbsp;
                                    <span class="datepicker-toggle">
                                    <aspxform:XCheckBox ID="chkInternalLogin2" runat="server" />
                                        </span>&nbsp;
                                    <span class="datepicker-toggle">
                                    <aspxform:XCheckBox ID="chkInternalLogin3" runat="server" />
                                        </span>
                                    <aspxform:XTextBox ID="txtInternalLogin1" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="txtInternalLogin2" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="txtInternalLogin3" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>

                                        <aspxform:XTextBox ID="txtInternalLoginName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                       
                                    <aspxform:XTextBox ID="txtInternalLogin" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
        
                                </td>
                            </tr>
                             <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <aspxform:XLabel ID="lblNoticeDateTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                    
                                    <aspxform:XLabel ID="lblNoticeDateNote1" runat="server"></aspxform:XLabel>
                                        
                                    
                                    <aspxform:XDateTimePicker ID="dtpNoticeDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                                       
                                     
                                    <aspxform:XLabel ID="lblNoticeDateNote2" runat="server"></aspxform:XLabel>
                                          
                                </td>
                            </tr>
                            </table>
                    </div>
                    <br />
                     <div class="mt=4">
                         <table class="table table-bordered ">
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <aspxform:XLabel ID="lblTopicTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XTextBox ID="txtTopic" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                </td>
                            </tr>
                             <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <aspxform:XLabel ID="lblPlatNameTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XTextBox ID="txtPlatName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                </td>
                            </tr>
                             <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <aspxform:XLabel ID="lblPlatSiteTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XTextBox ID="txtPlatSite" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                </td>
                            </tr>
                             <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <aspxform:XLabel ID="lblNoticeListTitle" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <aspxform:XLabel ID="lblNoticeListNote1" runat="server" CssClass="TableText font-red"></aspxform:XLabel><br />
                                    <aspxform:XLabel ID="lblNoticeListNote2" runat="server" CssClass="TableText font-red"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="txtNoticeList" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
                                </td>
                            </tr>
                        </table>
                    </div>
                    <br />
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
            var now = new Date();

            var Today = formatInputDate(now);

            $("#dtpNoticeDate input").val(Today);
            TOPCO.lockRejectForm();
        });
            validateMsg = {
                 NoNoticeImportantValue: '<%= PageLangs.Get("eform206_validate_NoNoticeImportantValue","作業類型為必填！") %>',
                 NoInternalLoginValue: '<%= PageLangs.Get("eform206_validate_NoInternalLoginValue","登入方式為必填！") %>',
                 NoNoticeDateValue: '<%= PageLangs.Get("eform206_validate_NoNoticeDateValue","申報日期為必填！") %>',
                NoTopicValue: '<%= PageLangs.Get("eform206_validate_NoTopicValue","主旨為必填！") %>',
                NoPlatNameValue: '<%= PageLangs.Get("eform206_validate_NoPlatNameValue","申報平台名稱為必填！") %>',
                NanPlatSiteValue: '<%= PageLangs.Get("eform206_validate_NanPlatSiteValue","申報平台網址為必填！") %>',
                NanNoticeListValue: '<%= PageLangs.Get("eform206_validate_NanNoticeList","說明為必填！") %>',
                NanFile: '<%= PageLangs.Get("eform206_validate_NanFile","當申請對外申報時，申請人應附加呈現於申報平台之畫面。") %>',
             };
        </script>
    </form>
</body>
</html>
