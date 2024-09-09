<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UCApproveType.ascx" TagName="ucApproveType" TagPrefix="uc3" %>

<script runat="server">
    private string cocode;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM148";
        var srv = new FRM148Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform148_FormName", "公函審閱用印");
        var bpStation = GetBPstation();

        //hfCocode.Value = _tamSrv.LoginUser.CoCode;
        hfCocode.Value = LoginUser.CoCode;
        
        //uctApproveType.CoCode = LoginUser.CoCode;
        //uctApproveType.DeptNo = LoginUser.UserDeptNo;
        //uctApproveType.EmpNo = LoginUser.UserID;
        //if (!uctApproveType.HasApproveType())
        //{
        //    //divApproveType.Visible = false;
        //    hidIsShowApproveType.Value = "false";
        //}
        //uctApproveType.BindTable = masterTable;

        chkIsGroupProjectVal.XDataBind = chkIsGroupProjectVal.GetBPMBindingString(masterTable);
        hidIsGroupProject.XDataBind = hidIsGroupProject.GetBPMBindingString(masterTable);

        ddlSealTypeId.XDataBind = ddlSealTypeId.GetBPMBindingString(masterTable);
        hidSealType.XDataBind = hidSealType.GetBPMBindingString(masterTable);
        ddlDocumentTypeId.XDataBind = ddlDocumentTypeId.GetBPMBindingString(masterTable);
        hidDocumentType.XDataBind = hidDocumentType.GetBPMBindingString(masterTable);
        txtGist.XDataBind = txtGist.GetBPMBindingString(masterTable);
        txtDescription.XDataBind = txtDescription.GetBPMBindingString(masterTable);

        hidIsGroupProject.HiddenExpress = string.Format("javascript('chkIsGroupProjectChange',{0})", chkIsGroupProjectVal.XDataBind);
        


        if (!uctApproveType.IsActive)
        {
            divApproveType.Visible = false;
            hidIsShowApproveType.Value = "false";
            //無專案
            hidSealType.HiddenExpress = string.Format("javascript('SealTypeIdValueChange',{0})", ddlSealTypeId.XDataBind);
            hidDocumentType.HiddenExpress = string.Format("javascript('DocumentTypeIdValueChange',{0})", ddlDocumentTypeId.XDataBind);
        }
        else { 
            //有專案
            hidSealType.HiddenExpress = string.Format("javascript('SealTypeIdValueProject',{0})", ddlSealTypeId.XDataBind);
            hidDocumentType.HiddenExpress = string.Format("javascript('DocumentTypeIdValueProject',{0})", ddlDocumentTypeId.XDataBind);

        }

        uctApproveType.BindTable = masterTable;

        chkIsGroupProjectVal.Text = PageLangs.Get("EForm148_CheckItem1", "集團專案");
        if (Request["did"] != null)//草稿
        {
            //集團專案等於Y顯示勾選
            chkIsGroupProjectVal.HiddenExpress = string.Format("javascript('hidIsGroupProjectShow',{0})", hidIsGroupProject.XDataBind);

        }
        InitializeLang();
        Bind(srv);
    }
    private void Bind(FRM148Service srv)
    {
        //ddlRequiredTypeId.Items.Insert(0, new ListItem("", ""));//下拉選單起始空
        //ddlCategoryId.Items.Insert(0, new ListItem("", ""));//下拉選單起始空
    }


    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {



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
    <script src="../../scripts/eForm/eform148.js?20240131001"></script>

</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <br />
                   <div id="divApproveType" class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm021_ApproveType", "簽核類別")%>
                            </div>
                            <div class="col-10 ContentB">
                                <uc3:ucApproveType ID="uctApproveType" runat="server" ReadOnly="false" />
                            </div>
                        </div>

                    <%--<div id="divApproveType" class="row TBborder" runat="server">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm021_ApproveType", "簽核類別")%>
                            </div>
                            <div class="col-10 ContentB">
                                <uc3:ucApproveType ID="uctApproveType" runat="server" ReadOnly="false" />
                            </div>
                        </div>--%>

                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span><%=PageLangs.Get("eform148_IsGroupProject", "集團專案")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XCheckBox ID="chkIsGroupProjectVal" runat="server" class="form-check-input" type="checkbox" checkedValue="Y" />
                            </div>
                        <aspxform:XTextBox ID="hidIsGroupProject" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform148_SealTypeId", "用印種類")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="ddlSealTypeId" runat="server">
                                <asp:ListItem Value="9" Text="登錄印鑑"></asp:ListItem>
                                    <asp:ListItem Value="16" Text="公文條戳"></asp:ListItem>
                            </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidSealType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform148_DocumentTypeId", "文件性質")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="ddlDocumentTypeId" runat="server">
                                <asp:ListItem Value="A" Text="公函"></asp:ListItem>
                                <asp:ListItem Value="B" Text="公函(重要)"></asp:ListItem>
                            </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidDocumentType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>

                    <br />
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform148_Gist", "主旨")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtGist" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform148_Description", "說明")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtDescription" runat="server" Rows="8" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                    <br />

                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" IsShowUploader="true"/>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false" />
                            <div class="not007" id="DesignRemark" >
                                <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm148_caption1", "若欲用印文件與原用印申請說明不符，印章保管人將退回此流程，請發起人重起簽核流程")%>
                                </h2>                        
                            </div>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" HasSave="True"/>
                    </div>
                </div>
            </section>


            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidIsShowApproveType" runat="server" />
                <input type="hidden" id="hfCocode" runat="server">
            </div>
            <div Style="display: none">
                
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            $(document).ready(function () {
                TOPCO.FnBeforeDraft = function (data) {
                    //暫存前事件
                    return applyDoTransaction(data);
                }
                TOPCO.FnBeforeSubmit = function (data) {
                    return applyDoTransaction(data);
                }

            });
		    TOPCO.FnsReady.push(function () {
			    //表單載入後事件
                TOPCO.lockRejectForm(); //退件後會將所有欄位(BPM控件)設定為唯讀
            });
            //必填欄位
            validateMsg = {
                uctApproveTypeValue: '<%= PageLangs.Get("eform021_validate_uctApproveType","請選擇簽核類別！") %>',
                ddlSealTypeIdValue: '<%= PageLangs.Get("eform148_SealTypeIdValue","請選擇用印種類") %>',
                ddlDocumentTypeIdValue: '<%= PageLangs.Get("eform148_DocumentTypeIdValue","請選擇文件性質") %>',
                txtGistValue: '<%= PageLangs.Get("eform148_GistValue","主旨必填") %>',
                txtDescriptionValue: '<%= PageLangs.Get("eform148_DescriptionValue","說明必填") %>',
                uctProjValue: '<%= PageLangs.Get("eform021_validate_uctProj","請選擇專案案號！") %>',
                AttachFilesValue: '<%= PageLangs.Get("eform148_AttachFilesValue","請上傳附件") %>',

            };
            valueText = {
                titleText: '<%= PageLangs.Get("eform148_titleText", "公函審閱用印")%>',
                yes: '<%= PageLangs.Get("eform148_yes", "是")%>',
                no: '<%= PageLangs.Get("eform148_no", "否")%>',
                
            };
        </script>
    </form>
</body>
</html>
