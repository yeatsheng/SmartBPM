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
        var masterTable = "FRM023";
        var srv = new FRM023Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform023_FormName", "印章制廢申請表");
        var bpStation = GetBPstation();

        hfCocode.Value = LoginUser.CoCode;

        ddlSealTypeId.XDataBind = ddlSealTypeId.GetBPMBindingString(masterTable);
        hidSealType.XDataBind = hidSealType.GetBPMBindingString(masterTable);
        ddlDocumentTypeId.XDataBind = ddlDocumentTypeId.GetBPMBindingString(masterTable);
        hidDocumentType.XDataBind = hidDocumentType.GetBPMBindingString(masterTable);
        txtGist.XDataBind = txtGist.GetBPMBindingString(masterTable);
        txtDescription.XDataBind = txtDescription.GetBPMBindingString(masterTable);


        





        if (Request["did"] != null)//草稿
        {


        }

        atcInterviewee.XDataBindText = atcInterviewee.GetBPMBindingString(tableName: masterTable, colName: "IntervieweeName");
        atcInterviewee.XDataBindValue = atcInterviewee.GetBPMBindingString(tableName: masterTable, colName: "IntervieweeID");
        atcInterviewee.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptno", Title = PageLangs.Get("eform217_deptno", "部門簡稱") });
        atcInterviewee.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = PageLangs.Get("eform217_deptabbv", "部門中文") });
        atcInterviewee.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform217_empno", "工號") });
        atcInterviewee.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform217_empnamec", "中文姓名") });

        atcIntervieweeOLD.XDataBindText = atcIntervieweeOLD.GetBPMBindingString(tableName: masterTable, colName: "IntervieweeName");
        atcIntervieweeOLD.XDataBindValue = atcIntervieweeOLD.GetBPMBindingString(tableName: masterTable, colName: "IntervieweeID");
        atcIntervieweeOLD.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptno", Title = PageLangs.Get("eform217_deptno", "部門簡稱") });
        atcIntervieweeOLD.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = PageLangs.Get("eform217_deptabbv", "部門中文") });
        atcIntervieweeOLD.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform217_empno", "工號") });
        atcIntervieweeOLD.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform217_empnamec", "中文姓名") });
        InitializeLang();
        Bind(srv);
    }
    private void Bind(FRM023Service srv)
    {
        atcInterviewee.DataSource = srv.GetInterviewee();
        atcInterviewee.DataBind();

        atcIntervieweeOLD.DataSource = srv.GetIntervieweeOLD();
        atcIntervieweeOLD.DataBind();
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
    <script src="../../scripts/eForm/eform023.js?20240131001"></script>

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

                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_SealTypeId", "印鑑類別選擇")%></span>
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
                                <span><%=PageLangs.Get("eform023_DocumentTypeId", "申請原因")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="ddlDocumentTypeId" runat="server">
                                <asp:ListItem Value="A" Text="原始申請"></asp:ListItem>
                                <asp:ListItem Value="B" Text="重製"></asp:ListItem>
                                <asp:ListItem Value="C" Text="註銷申請"></asp:ListItem>
                            </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="hidDocumentType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm217_Interviewee", "保管人")%>
                            </div>
                            <div class="col-10 ContentB">
                                <cc1:AutoComplete ID="atcInterviewee" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec">
                            </cc1:AutoComplete>
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_DocumentTypeId", "承辦刻印單位")%></span>
                            </div>
                        <%--取用R2表--%>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="XDropDownList1" runat="server">
                                <asp:ListItem Value="A" Text="行政(台北)"></asp:ListItem>
                                <asp:ListItem Value="B" Text="行政(新竹)"></asp:ListItem>
                                <asp:ListItem Value="C" Text="行政(台南)"></asp:ListItem>
                                    <asp:ListItem Value="C" Text="工地"></asp:ListItem>
                            </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="XTextBox1" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm217_Interviewee", "原保管人")%>
                            </div>
                            <div class="col-10 ContentB">
                                <cc1:AutoComplete ID="atcIntervieweeOLD" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec">
                            </cc1:AutoComplete>
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_DocumentTypeId", "舊印章處理方式")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDropDownList ID="XDropDownList2" runat="server">
                                <asp:ListItem Value="A" Text="註銷"></asp:ListItem>
                                <asp:ListItem Value="B" Text="保留"></asp:ListItem>
                            </aspxform:XDropDownList>
                                <aspxform:XTextBox ID="XTextBox2" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>

                    <br />
                    <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                <%--<aspxform:XLabel ID="lblStage1Title" runat="server" CssClass="fw-bold"></aspxform:XLabel>--%>
                                 ■<%=PageLangs.Get("EForm217_remark", "申請事由及用途說明")%>
                            </div> 
                        </div>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 ContentB d-flex align-items-center pt-1 pb-1">
                                <aspxform:XTextBox ID="txtAnomaly" runat="server" Rows="6" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                 ■<%=PageLangs.Get("EForm217_remark", "刻印內容")%>
                            </div> 
                        </div>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 ContentB d-flex align-items-center pt-1 pb-1">
                                <aspxform:XTextBox ID="XTextBox5" runat="server" Rows="6" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                 ■<%=PageLangs.Get("EForm217_remark", "刻印格式說明")%>
                            </div> 
                        </div>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 ContentB d-flex align-items-center pt-1 pb-1">
                                <aspxform:XTextBox ID="XTextBox6" runat="server" Rows="6" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                            </div>
                        </div>

                     <br />
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_Gist", "主旨")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtGist" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_Description", "說明")%></span>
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
                                <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm023_caption1", "若欲用印文件與原用印申請說明不符，印章保管人將退回此流程，請發起人重起簽核流程")%>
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
                ddlSealTypeIdValue: '<%= PageLangs.Get("eform023_SealTypeIdValue","請選擇用印種類") %>',
                ddlDocumentTypeIdValue: '<%= PageLangs.Get("eform023_DocumentTypeIdValue","請選擇文件性質") %>',
                txtGistValue: '<%= PageLangs.Get("eform023_GistValue","主旨必填") %>',
                txtDescriptionValue: '<%= PageLangs.Get("eform023_DescriptionValue","說明必填") %>',
                uctProjValue: '<%= PageLangs.Get("eform021_validate_uctProj","請選擇專案案號！") %>',
                AttachFilesValue: '<%= PageLangs.Get("eform023_AttachFilesValue","請上傳附件") %>',

            };
            valueText = {
                titleText: '<%= PageLangs.Get("eform023_titleText", "公函審閱用印")%>',
                yes: '<%= PageLangs.Get("eform023_yes", "是")%>',
                no: '<%= PageLangs.Get("eform023_no", "否")%>',

            };
        </script>
    </form>
</body>
</html>
