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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UCApproveType.ascx" TagName="ucApproveType" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>


<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM148";
        var srv = new FRM148Service(_dbSrv);
        var _procSrv = new ProcessService();
        var formData = GetFormData<Form148Data>();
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



        //各關卡是否開放同意及瞭解鈕
        var groupChairman=_procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董
        var chairman=_procSrv.GetBPRoleUser("A", "Chairman");
        var authoritydirector = "";
        if (new List<string> { "H", "H01", "P" }.Any(x => formData.APP_EFORM_COMMON.Cocode == x))
            authoritydirector = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "AuthorityDirector");
        var allowDept = new List<string> { "00G00", "000D0", "00G50" }.Exists(x => x == formData.APP_EFORM_COMMON.ApplyDeptNO);//00G00崇越策略長室
        var allowCocode = new List<string> { "J07", "J10", "J17", "J18" }.Exists(x => x == formData.APP_EFORM_COMMON.Cocode);

        if (Request["pid"] != null)
        {
            if (LoginUser.UserID.Equals(groupChairman) && (!formData.APP_EFORM_COMMON.Cocode.Equals("A") || !allowDept) && !allowCocode)
            {
                uceFormApply.HasUnderstand = true;
                uceFormApply.HasApprove = false;
            }
            if (bpStation.Equals("B") || bpStation.Equals("F"))
            {
                uceFormApply.HasUnderstand = true;

                if (bpStation.Equals("B"))
                    uceFormApply.HasRemind = true;
            }
            if (new List<string> { "H", "H01", "P" }.Any(x => formData.APP_EFORM_COMMON.Cocode == x) && bpStation.Equals("A") && (LoginUser.UserID.Equals(chairman) || LoginUser.UserID.Equals(authoritydirector)))
            {
                uceFormApply.HasUnderstand = true;
            }
        }

        ////在集團董事長的前一個簽核者關卡，上呈集團董事長勾選不需要時，顯示上呈按鈕
        //if (bpStation.Equals("A") && LoginUser.UserID.Equals(srv.ReportToPreSigner(formData, LoginUser)) && formData.FRM148.IsReportToChairman.Equals("N"))
        //{
        //    uceFormApply.HasReportTo = true;
        //    hidIsReportToChairman.Value = "NO"; //送件的狀態判斷，送件略過集董
        //}

        hidGroupChairman.Value = groupChairman;
        //在集團董事長的前一個簽核者關卡顯示上呈按鈕
        if (GetBPstation().Equals("D") && LoginUser.UserID.Equals(srv.ReportToPreSigner(formData, LoginUser)))
        {
            uceFormApply.HasReportTo = true;
            hidIsReportToChairman.Value = "NO"; //送件的狀態判斷，送件略過集董
        }

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
            hidDestinationUserD.Value = formData.FRM148.DestinationUserD;
        }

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
    <title><%=PageLangs.Get("eform148_FormName", "公函審閱用印")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
<script src="../../scripts/eForm/eform148.js?20240115003"></script>
    
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="true"></uc3:uceFormHeader>
            </header>
            <setion class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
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
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" />
                        <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />                     
                    </div>
         
                </div>
            </setion>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidIsShowApproveType" runat="server" />
                <input type="hidden" id="hidApproveType" runat="server">
                <input type="hidden" id="hidDestinationUserD" runat="server">
                <input type="hidden" id="hidIsReportToChairman" runat="server">
                <input type="hidden" id="hidGroupChairman" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
        <script type="text/javascript">
            $(document).ready(function () {
                debugger;
                TOPCO.FnBeforeDraft = function (data) {
                    //暫存前事件
                    return approveDoTransaction(data);
                }

                TOPCO.FnBeforeSubmit = function (data, action) {
                    //送件前事件
                    return approveDoTransaction(data, action);
                }

                

            });
            //必填欄位
            validateMsg = {
                AttachFilesValue: '<%= PageLangs.Get("eform148_AttachFilesValue","請上傳附件") %>',
                atcTakerEmpNoValue: '<%= PageLangs.Get("eform148_TakerEmpNoValue","請選擇接單人") %>',
                
            };
        </script>
    </form>
</body>
</html>

