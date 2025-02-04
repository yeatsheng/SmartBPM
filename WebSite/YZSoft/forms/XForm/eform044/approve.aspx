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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM044";
        var srv = new FRM044Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_044", "留職停薪復職申請表");
        Title = formName;
        uceFormHeader.FormName = formName;

        if (Request["tid"] != null)
        {
            hfDataTid.Value = Request["tid"].ToString();
            if (Request["pid"] != null)
            {
                hfDataPid.Value = Request["pid"].ToString();
            }
            hfBpStation.Value = GetBPstation();
        }

        // 多國語處理
        InitializeLang();

        #region BPM綁定主表資料欄位
        //hidLeaveFormInstID.XDataBind = hidLeaveFormInstID.GetBPMBindingString(masterTable);
        txtBackEmpName.XDataBind = txtBackEmpName.GetBPMBindingString(masterTable);
        txtBackEmpno.XDataBind = txtBackEmpno.GetBPMBindingString(masterTable);
        txtLeaveDutyScript.XDataBind = txtLeaveDutyScript.GetBPMBindingString(masterTable);
        txtLeaveDClass.XDataBind = txtLeaveDClass.GetBPMBindingString(masterTable);
        hidHireDate.XDataBind = hidHireDate.GetBPMBindingString(masterTable);
        //txtSLeaveDate.XDataBind = txtSLeaveDate.GetBPMBindingString(masterTable);
        hidSLeaveDate.XDataBind = hidSLeaveDate.GetBPMBindingString(masterTable);
        hidELeaveDate.XDataBind = hidELeaveDate.GetBPMBindingString(masterTable);
        txtLeaveScript.XDataBind = txtLeaveScript.GetBPMBindingString(masterTable);
        //lblAccountReserved.XDataBind = lblAccountReserved.GetBPMBindingString(masterTable);
        //lblLeavesReserved.XDataBind = lblLeavesReserved.GetBPMBindingString(masterTable);
        hidBackDate.XDataBind = hidBackDate.GetBPMBindingString(masterTable);

        lblCocodeName.XDataBind = lblCocodeName.GetBPMBindingString(masterTable);
        //hidBackDeptno.XDataBind = hidBackDeptno.GetBPMBindingString(masterTable);
        //hidBackDeptName.XDataBind = hidBackDeptName.GetBPMBindingString(masterTable);
        lblBackDutyName.XDataBind = lblBackDutyName.GetBPMBindingString(masterTable);
        lblBackDClass.XDataBind = lblBackDClass.GetBPMBindingString(masterTable);
        //hidBackDClass.XDataBind = hidBackDClass.GetBPMBindingString(masterTable);
        PrepareComputerVal.XDataBind = PrepareComputerVal.GetBPMBindingString(masterTable);
        //BackEmpno, BackEmpName
        #endregion

        //A-階層主管，簽核按鈕顯示同意、瞭解和退件
        if (GetBPstation() == "A")
        {
            uceFormApply.HasUnderstand = true;
        }


        //Bind(srv);
        var formData = GetFormData<Form044Data>();
        var FormUrl = formData.FRM044.FormUrl;
        var AttachList = formData.FRM044.AttachList;
        if (string.IsNullOrEmpty(FormUrl))
        {
            XHyperLink1.Visible = false;
        }
        else
        {
            XHyperLink1.NavigateUrl = ResolveUrl(FormUrl);
            XHyperLink1.Text = AttachList;
            XHyperLink1.Visible = true;
        }
        var deptVal = "(" + formData.FRM044.BackDeptno + ")" + formData.FRM044.BackDeptName;
        deptV.Text = deptVal;

        var BackDateV = DateTime.Parse(formData.FRM044.BackDate).ToString("yyyy/MM/dd");
        BackDateVal.Text = BackDateV;
        var SLeaveDate = DateTime.Parse(formData.FRM044.SLeaveDate).ToString("yyyy/MM/dd");
        var ELeaveDate = DateTime.Parse(formData.FRM044.ELeaveDate).ToString("yyyy/MM/dd");
        var DateVal = SLeaveDate + "~" + ELeaveDate;
        SEDateVal.Text = DateVal;

        var HireDateV = DateTime.Parse(formData.FRM044.HireDate).ToString("yyyy/MM/dd");
        HireDateVal.Text = HireDateV;

        // 呼叫 SetLabelText 方法設定各個標籤的文字
        SetLabelText(lblAccountReservedVal, formData.FRM044.AccountReserved);
        SetLabelText(lblLeavesReservedVal, formData.FRM044.LeavesReserved);
        SetLabelText(PrepareComputerVal, formData.FRM044.PrepareComputer);


        //if (formData.FRM044.AccountReserved == "1")
        //{
        //    lblAccountReservedVal.Text = PageLangs.Get("EForm044_lblLang1", "是");
        //}
        //else {
        //    lblAccountReservedVal.Text = PageLangs.Get("EForm044_lblLang2", "否");
        //}

        //if (formData.FRM044.LeavesReserved == "1")
        //{
        //    lblLeavesReservedVal.Text = PageLangs.Get("EForm044_lblLang1", "是");
        //}
        //else { 
        //lblLeavesReservedVal.Text = PageLangs.Get("EForm044_lblLang2", "否");
        //}
        //if (formData.FRM044.PrepareComputer == "1")
        //{
        //    PrepareComputerVal.Text = PageLangs.Get("EForm044_lblLang1", "是");
        //}
        //else { 
        //PrepareComputerVal.Text = PageLangs.Get("EForm044_lblLang2", "否");
        //}

        lblBackDClass.HiddenExpress = string.Format("javascript('ApproveBackDClassVal',{0})", lblBackDClass.XDataBind);

    }
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        //foreach (ListItem listItem in rblAreaId.Items)
        //{
        //    listItem.Text = PageLangs.Get(string.Format("EForm044_AreaId_{0}", listItem.Value), listItem.Text);
        //}
    }
    private void Bind(FRM044Service srv)
    {



    }
    private void SetLabelText(Label label, string value)
    {
        label.Text = PageLangs.Get(value == "1" ? "EForm044_lblLang1" : "EForm044_lblLang2", value == "1" ? "是" : "否");
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("EFormName_044", "留職停薪復職申請表")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713044">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624044"></script>
    <script src="../../scripts/eForm/eform044.js?20241227009"></script>
</head>
    
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="A" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm044_attach", "原留停表單")%>
                        </div>
                        <div class="col-10">
                            <div class="row ContentB">  
                                <div class="col-12">
                                    <aspxform:XHyperLink ID="XHyperLink1" runat="server" Target="_blank"  CssClass="left-align-link"></aspxform:XHyperLink>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm044_NAame", "員工姓名")%>
                        </div>
                        <div class="col-4 ContentB ">
                            <aspxform:XTextBox ID="txtBackEmpName" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("CustomerComplaintQuery_EMPNO", "員工編號")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtBackEmpno" runat="server" CssClass="w-100"  ReadOnly="true" ></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm_ApplyInfo_DutyScript", "職稱")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtLeaveDutyScript" runat="server" CssClass="w-100" ReadOnly="true" ></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm_ApplyInfo_Dclass", "職等")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtLeaveDClass" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm_ApplyInfo_HireDate", "到職日期")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="HireDateVal" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidHireDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm044_RDate", "申請留停期間")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="SEDateVal" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidSLeaveDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidELeaveDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <%--<aspxform:XTextBox ID="txtSLeaveDate" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>--%>
                        </div>  <%--ELeaveDate--%>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm044_Description", "原因說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtLeaveScript" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm044_matters", "留職其他事項")%>
                        </div>
                        <div class="col-10 ContentB">
                            <div class="row ">
                                <div class="col-12 tr-box">
                                    <%=PageLangs.Get("EForm044_AccountReserved1", "(1)帳號保留：")%>
                                    <aspxform:XLabel ID="lblAccountReservedVal" runat="server" ></aspxform:XLabel>
                                </div>

                            <div class="col-12 tr-box">
                                <%=PageLangs.Get("EForm044_LeavesReserved1", "(1)特休保留：")%>
                                <aspxform:XLabel ID="lblLeavesReservedVal" runat="server" ></aspxform:XLabel>                             
                                </div>

                    </div>
                            
                           
                            
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm044_reinstatement", "復職日期")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="BackDateVal" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidBackDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm044_company", "復職公司別")%>
                            </div>
                            <div class="col-5 ContentB d-flex align-items-center">
                                <aspxform:XLabel ID="lblCocodeName" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm044_Dept", "復職部門")%>
                            </div> 
                            <div class="col-5 ContentB d-flex align-items-center">
                                <aspxform:XTextBox ID="deptV" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm044_BackDutyName", "復職職稱")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblBackDutyName" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm044_BackDClassName", "復職職等")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblBackDClass" runat="server"></aspxform:XLabel>
                            
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm044_PrepareComputer", "準備電腦")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="PrepareComputerVal" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">

                        </div>
                        <div class="col-4 ContentA AlignL">
                        </div>
                    </div>
                    
                    <div class="not007">
                        </br>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm044_caption_1", "註1：復職後之職務、工作內容、職級與薪資，則視復職時之組織狀況而定，不以留職停薪前原職務職薪為限。")%>
                        </p></br>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm044_caption_2", "註2：留職停薪之職位應予以保留待留職停薪員工復職，若有人力需求，應以臨時人員補充。")%>
                        </p>
                        
                    </div>


                    <div class="mt-4">
                        <!-- 各表單內容 -->
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" IsShowUploader="true" ReadOnly="true" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
                <input type="hidden" id="hfJsonFormData" runat="server">
                 <input type="hidden" id="hfBpStation" runat="server">
                <input type="hidden" id="Hidden1" runat="server">
            </div>

            <div>
<%--                <aspxform:XTextBox ID="hidBackDeptno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                <aspxform:XTextBox ID="hidBackDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>--%>
                <input type="hidden" id="hfTempDataDid" runat="server">
                <input type="hidden" id="hfTempData" runat="server">
                <input type="hidden" id="hfDataPid" runat="server">
                <input type="hidden" id="hfDataTid" runat="server">
                <input type="hidden" id="hfIsReject" runat="server">
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
            };

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                //return DoTransaction(data);
                var bpStation = $("#hfBpStation").val();
                debugger;
                //sendHR();
                if (bpStation === "FINISH") {//FINISH
                    sendHR();

                }
            };

            TOPCO.FnsReady.push(function (data) {
                //表單載入後事件


            });


            TOPCO.FnAfterPost = function (data) {
                //送件提交後事件   
                
            };
            TOPCO.FnAfterRecedeApply = function (data) {
                //退件給申請人事件                    
            };
            TOPCO.FnAfterRecedeOther = function (data) {
                //退件給非申請人事件
            };
            TOPCO.FnBeforeRecede = function (data) {
                //退件前觸發事件
                //return RecedValidation(data);
            };
            TOPCO.FnAttachmentsReady = function () {
                
            };

            valueText = {
                titleFolioText: '<%= PageLangs.Get("eform094_titleFolioText", "留職停薪復職申請表")%>',
            };

        </script>

    </form>


    
</body>
</html>
