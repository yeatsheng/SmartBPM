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

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM148";


        var srv = new FRM148Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform148_FormName", "公函審閱用印");
        var bpStation = GetBPstation();


        uctApproveType.CoCode = LoginUser.CoCode;
        uctApproveType.DeptNo = LoginUser.UserDeptNo;
        uctApproveType.EmpNo = LoginUser.UserID;
        if (!uctApproveType.HasApproveType())
        {
            //divApproveType.Visible = false;
            hidIsShowApproveType.Value = "false";
        }
        uctApproveType.BindTable = masterTable;

        chkIsGroupProject.XDataBind = chkIsGroupProject.GetBPMBindingString(masterTable);
        ddlSealTypeId.XDataBind = ddlSealTypeId.GetBPMBindingString(masterTable);
        hidSealType.XDataBind = hidSealType.GetBPMBindingString(masterTable);
        ddlDocumentTypeId.XDataBind = ddlDocumentTypeId.GetBPMBindingString(masterTable);
        hidDocumentType.XDataBind = hidDocumentType.GetBPMBindingString(masterTable);
        txtGist.XDataBind = txtGist.GetBPMBindingString(masterTable);
        txtDescription.XDataBind = txtDescription.GetBPMBindingString(masterTable);




        chkIsGroupProject.Text = PageLangs.Get("EForm148_CheckItem1", "集團專案");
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
    <script src="../../scripts/eForm/eform148.js?20240115002"></script>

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

                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span><%=PageLangs.Get("eform148_FormNeed", "集團專案")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XCheckBox ID="chkIsGroupProject" runat="server" class="form-check-input" type="checkbox" checkedValue="Y" />
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform148_FormNeed", "用印種類")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="ddlSealTypeId" runat="server">
                                <asp:ListItem Value="9" Text="登入印鑑"></asp:ListItem>
                            </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidSealType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform148_FormNeed", "文件性質")%></span>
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
                                <span><%=PageLangs.Get("eform148_FormNeed", "主旨")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtGist" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform148_FormNeed", "說明")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtDescription" runat="server" Rows="8" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>

                    <br />

                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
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
                     //windowsconfrim(data);
                    
       
                }
            });
		    TOPCO.FnsReady.push(function () {
			    //表單載入後事件
                TOPCO.lockRejectForm(); //退件後會將所有欄位(BPM控件)設定為唯讀
            });
            //必填欄位
            validateMsg = {
                
                txtFormNeedIdValue: '<%= PageLangs.Get("eform148_FormNeedIdValue","表單需求為必填") %>',
                txtCaseNameValue: '<%= PageLangs.Get("eform148_CaseNameValue","案件名稱為必填") %>',            
                ddlCategoryIDValue: '<%= PageLangs.Get("eform148_CategoryIDValue","請選擇案件類別") %>', 
                txtCategoryOtherDescValue: '<%= PageLangs.Get("eform148_CategoryOtherDescValue","其他為必填") %>',
                atcTakerEmpNoValue: '<%= PageLangs.Get("eform148_TakerEmpNoValue","請選擇接單人") %>',
                txtRequiredTypeValue: '<%= PageLangs.Get("eform148_RequiredTypeValue","請選擇設計") %>',
                txtRequiredType2Value: '<%= PageLangs.Get("eform148_RequiredType2Value","請選擇影像") %>',
                txtRequiredQtyValue: '<%= PageLangs.Get("eform148_RequiredQtyValue1","數量(份)必填") %>',
                txtRequiredDescriptionValue: '<%= PageLangs.Get("eform148_DescriptionValue1","說明/用途/對象/擺放位置必填") %>',  
                txtPlacementValue: '<%= PageLangs.Get("eform148_PlacementValue1","規格/尺寸必填") %>',
                AttachFilesValue: '<%= PageLangs.Get("eform148_AttachFilesValue","請上傳附件") %>',

            };
        </script>
    </form>
</body>
</html>
