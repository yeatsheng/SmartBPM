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
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM044";
        var srv = new FRM044Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_044", "留職停薪復職申請表");
        Title = formName;
        uceFormHeader.FormName = formName;
        var bpStation = GetBPstation();
        hidBpStation.Value = bpStation;

        ////表單權限控管
        //if (!srv.CheckPermission(LoginUser.CoCode, LoginUser.UserID))
        //{
        //    HasPermission = false;
        //    PermissionMsg = PageLangs.Get("eform044_CheckUser", "您沒有權限！");
        //    return;
        //}

        // 多國語處理
        InitializeLang();





        //if (Request["tid"] != null)//退件
        //{
        //    atcAttachList.Enabled = false;

        //    //txtBuisnessTripList.Enabled = false;
        //}

        #region BPM綁定主表資料欄位
        hidLeaveFormInstID.XDataBind = hidLeaveFormInstID.GetBPMBindingString(masterTable);
        txtBackEmpName.XDataBind = txtBackEmpName.GetBPMBindingString(masterTable);
        txtBackEmpno.XDataBind = txtBackEmpno.GetBPMBindingString(masterTable);
        txtLeaveDutyScript.XDataBind = txtLeaveDutyScript.GetBPMBindingString(masterTable);
        txtLeaveDClass.XDataBind = txtLeaveDClass.GetBPMBindingString(masterTable);
        txtHireDate.XDataBind = txtHireDate.GetBPMBindingString(masterTable);
        txtSLeaveDate.XDataBind = txtSLeaveDate.GetBPMBindingString(masterTable);
        hidELeaveDate.XDataBind = hidELeaveDate.GetBPMBindingString(masterTable);
        txtLeaveScript.XDataBind = txtLeaveScript.GetBPMBindingString(masterTable);
        rblAccountReserved.XDataBind = rblAccountReserved.GetBPMBindingString(masterTable);
        rblLeavesReserved.XDataBind = rblLeavesReserved.GetBPMBindingString(masterTable);
        dtpBackDate.XDataBind = dtpBackDate.GetBPMBindingString(masterTable);

        rblPrepareComputer.XDataBind = rblPrepareComputer.GetBPMBindingString(masterTable);
        #endregion

        atcAttachList.XDataBindText = atcAttachList.GetBPMBindingString(tableName: masterTable, colName: "AttachList");
        atcAttachList.XDataBindValue = atcAttachList.GetBPMBindingString(tableName: masterTable, colName: "AttachList");


        atcAttachList.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("CustomerComplaintQuery_EMPNO", "員工編號"), Width = 80 });
        atcAttachList.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("ChineseName", "中文姓名"), Width = 80 });
        atcAttachList.Columns.Add(new AutoCompleteColumn { BaseFieldName = "FormInstID", Title = PageLangs.Get("DocNo", "單號"), Width = 70 });
        atcAttachList.Columns.Add(new AutoCompleteColumn { BaseFieldName = "Folio", Title = PageLangs.Get("EForm_FormHistory_eFormInfo", "表單資訊"), Width = 170 });


        hidAuditCoCode.XDataBind = hidAuditCoCode.GetBPMBindingString(masterTable);
        atcEmpCocode.XDataBindText = atcEmpCocode.GetBPMBindingString(tableName: masterTable, colName: "CocodeName");
        atcEmpCocode.XDataBindValue = atcEmpCocode.GetBPMBindingString(tableName: masterTable, colName: "EmpCocode");
        atcBackDeptno.XDataBindText = atcBackDeptno.GetBPMBindingString(tableName: masterTable, colName: "BackDeptName");
        atcBackDeptno.XDataBindValue = atcBackDeptno.GetBPMBindingString(tableName: masterTable, colName: "BackDeptno");
        hidBackDeptName.XDataBind = hidBackDeptName.GetBPMBindingString(masterTable);
        hidBackDeptno.XDataBind = hidBackDeptno.GetBPMBindingString(masterTable);

        ddlBackDutyType.XDataBind = ddlBackDutyType.GetBPMBindingString(masterTable);
        hidBackDutyTypeName.XDataBind = hidBackDutyTypeName.GetBPMBindingString(masterTable);
        hidFormUrl.XDataBind = hidFormUrl.GetBPMBindingString(masterTable);
        hidAttachFormUrl.XDataBind = hidAttachFormUrl.GetBPMBindingString(masterTable);
        ddlBackDutyNo.XDataBind = ddlBackDutyNo.GetBPMBindingString(masterTable);
        hidBackDutyName.XDataBind = hidBackDutyName.GetBPMBindingString(masterTable);
        hidBackDClass.XDataBind = hidBackDClass.GetBPMBindingString(masterTable);
        ddlBackDClassName.XDataBind = ddlBackDClassName.GetBPMBindingString(masterTable);
        linkAttach.HiddenExpress = string.Format("javascript('setAttachLink',{0})", hidAttachFormUrl.XDataBind);

        hidBackDutyTypeName.HiddenExpress = string.Format("javascript('ddlBackDutyTypeChange',{0})", ddlBackDutyType.XDataBind);
        hidBackDutyName.HiddenExpress = string.Format("javascript('ddlBackDutyNoChange',{0})", ddlBackDutyNo.XDataBind);
        hidBackDClass.HiddenExpress = string.Format("javascript('hidBackDClassChange',{0})", hidBackDClass.XDataBind);
        Bind(srv);

        if (Request["did"] != null)//草稿
        {
            txtHireDate.HiddenExpress = string.Format("javascript('txtHireDateChange',{0})", txtHireDate.XDataBind);
            txtSLeaveDate.HiddenExpress = string.Format("javascript('rangeDateChange',{0})", txtSLeaveDate.XDataBind);

        }
        else if (Request["tid"] != null) { //退件

            txtHireDate.HiddenExpress = string.Format("javascript('txtHireDateChange',{0})", txtHireDate.XDataBind);
            txtSLeaveDate.HiddenExpress = string.Format("javascript('rangeDateChange',{0})", txtSLeaveDate.XDataBind);
        }
        else
        {

        }

    }

    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        foreach (AutoCompleteColumn column in atcEmpCocode.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm049_ChangeEmpCocode_{0}", column.BaseFieldName), column.Title);
        }
        foreach (ListItem listItem in rblPrepareComputer.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm044_PrepareComputer_{0}", listItem.Value), listItem.Text);
        }
    }
    private void Bind(FRM044Service srv)
    {
        atcAttachList.DataSource = srv.GetForm042Service(LoginUser.UserID, LoginUser.CoCode);
        //atcAttachList.DataSource = srv.GetAttachForm042(LoginUser.UserID, LoginUser.CoCode);
        atcAttachList.DataBind();
        atcEmpCocode.DataSource = srv.GetCocodeDataTable();
        atcEmpCocode.DataBind();
        atcBackDeptno.DataSource = srv.GetDeptData(LoginUser.CoCode);
        atcBackDeptno.DataBind();
        //ddlBackDutyNo.DataSource = srv.GetBackDutyNo();
        //ddlBackDutyNo.DataBind();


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
    <script src="../../scripts/eForm/eform044.js?20250327002"></script>
<style>

.disabled {
    opacity: 0.5;
    pointer-events: none;
}

</style>
</head>
<body>

    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="A"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm044_attach", "原留停表單")%>
                        </div>
                        <div class="col-10">
                            <div class="row ContentB">  
                                <div class="col-12">
                                    <aspxform:XTextBox ID="hidAttachList" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <cc1:AutoComplete ID="atcAttachList" runat="server" ValueField="Folio" TextField="Folio" SearchField="empno,empnamec,FormInstID,Folio" OnClientSelectedValueChanged="atcAttachListOnChange"></cc1:AutoComplete>
                        <aspxform:XHyperLink ID="linkAttach" runat="server" Visible="false" Target="_blank"></aspxform:XHyperLink>
                                </div>
                                <aspxform:XTextBox ID="hidFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidAttachFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <%--<div class="col-12 TableText">
                                    <span class="font-red"><%=PageLangs.Get("EForm044_detpmark", "(註：附加出差申請單將帶入出差申請期間)")%></span>
                                </div>--%>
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
                            <aspxform:XTextBox ID="txtHireDate" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">	
                            <%=PageLangs.Get("EForm044_RDate", "申請留停期間")%>
                        </div>
                        <div class="col-4 ContentB">
                            <aspxform:XTextBox ID="txtSLeaveDate" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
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
                            <aspxform:XTextBox ID="XTextBox2" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblAccountReserved" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                <asp:ListItem Value="0" id="rblAccountReserved_1" type="radio" name="AccountReservedOptions" Text="否"></asp:ListItem>
                                <asp:ListItem Value="1" id="rblAccountReserved_2" type="radio" name="AccountReservedOptions" Text="是" ></asp:ListItem>
                            </aspxform:XRadioButtonList>                        
                                </div>

                            <div class="col-12 tr-box">
                                <%=PageLangs.Get("EForm044_LeavesReserved1", "(1)特休保留：")%>
                            <aspxform:XTextBox ID="XTextBox1" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblLeavesReserved" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                <asp:ListItem Value="0" id="rblLeavesReserved_1" type="radio" name="LeavesReservedOptions" Text="否"></asp:ListItem>
                                <asp:ListItem Value="1" id="rblLeavesReserved_2" type="radio" name="LeavesReservedOptions" Text="是" ></asp:ListItem>
                            </aspxform:XRadioButtonList>                                
                                </div>

                                </div>
                            
                           
                            
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm044_reinstatement", "復職日期")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDateTimePicker ID="dtpBackDate" BorderWidth=1 BorderColor=#DCDCDC runat=server ></aspxform:XDateTimePicker>
                        </div>
                    </div>

                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm044_company", "復職公司別")%>
                            </div>
                            <div class="col-5 ContentB d-flex align-items-center">
                                <cc1:AutoComplete ID="atcEmpCocode" runat="server" ValueField="cocode" TextField="coabbv" SearchField="cocode">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="cocode" Title="公司別" Width="50px" />
                                        <cc1:AutoCompleteColumn BaseFieldName="coabbv" Title="公司名稱" Width="80px" />
                                    </Columns>
                                </cc1:AutoComplete>
                                <input type="hidden" id="hfAcSelectCocodeCacheName" runat="server" />

                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm044_Dept", "復職部門")%>
                            </div>
                            <div class="col-5 ContentB d-flex align-items-center">
                                <cc1:AutoComplete ID="atcBackDeptno" TextField="CombinedField" ValueField="deptno"
                                    runat="server" SearchField="deptno,deptabbv,leader,leadername">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="deptno" HorizontalAlign="Center" Width="120px" Title="部門編號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="deptabbv" HorizontalAlign="Center" Width="100px" Title="部門名稱" />

                                    </Columns>
                                </cc1:AutoComplete>

                            </div>
                        </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">	
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm044_BackDutyType", "復職職務類別")%>
                        </div>
                        <div class="col-10 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlBackDutyType" runat="server">
                                <asp:ListItem Value="" Text="請選擇.."></asp:ListItem>
                                <asp:ListItem Value="1" Text="A管理類"></asp:ListItem>
                                <asp:ListItem Value="2" Text="B業務類"></asp:ListItem>
                                <asp:ListItem Value="3" Text="C工程/技術/資訊類"></asp:ListItem>
                                <asp:ListItem Value="4" Text="D業務幕僚類"></asp:ListItem>
                                <asp:ListItem Value="5" Text="E行政幕僚類"></asp:ListItem>
                            </aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidBackDutyTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <input type="hidden" id="Hidden1" runat="server" />
                        </div>
                     </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm044_BackDutyName", "復職職稱")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
<%--<aspxform:XDropDownList ID="ddlBackDutyNo" runat="server" DataTextField="NEWTYPE" DataValueField="DUTYNO"></aspxform:XDropDownList>--%>
<aspxform:XDropDownList ID="ddlBackDutyNo" runat="server" DataTextField="NEWTYPE" DataValueField="DUTYNO"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidBackDutyName" runat="server" HiddenInput="true" ></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm044_BackDClassName", "復職職等")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlBackDClassName" runat="server" DataTextField="NEWTYPE" DataValueField="DUTYNO"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidBackDClass" runat="server" HiddenInput="true" ></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm044_PrepareComputer", "準備電腦")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <%--<aspxform:XTextBox ID="hidArea" runat="server" HiddenInput="true"></aspxform:XTextBox>--%>
                            <aspxform:XRadioButtonList ID="rblPrepareComputer" runat="server" RepeatDirection="Horizontal" >
                                <asp:ListItem Value="0" id="rblPrepareComputer_1" type="radio" name="PrepareComputerOptions" Text="否"></asp:ListItem>
                                <asp:ListItem Value="1" id="rblPrepareComputer_2" type="radio" name="PrepareComputerOptions" Text="是" ></asp:ListItem>
                            </aspxform:XRadioButtonList>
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
                        <%--<uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" HasOption="true"></uc3:ucSelectCoSign>--%>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" IsShowUploader="true" ReadOnly="false" />
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
            </div>

            <div>
                <aspxform:XTextBox ID="hidAuditCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                <aspxform:XTextBox ID="hidBackDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                <aspxform:XTextBox ID="hidBackDeptno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                <aspxform:XTextBox ID="hidLeaveFormInstID" runat="server" HiddenInput="true"></aspxform:XTextBox>
                <aspxform:XTextBox ID="hidELeaveDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                <input type="hidden" id="Hidden6" runat="server">
                <input type="hidden" id="Hidden7" runat="server">
                <input type="hidden" id="Hidden8" runat="server">
                <input type="hidden" id="Hidden9" runat="server">
            </div>
            <div>
            </div>
        </div>
        <uc3:loading ID="Loading" runat="server"></uc3:loading>

    </form>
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
            TOPCO.lockRejectForm(); //退件後會將所有欄位(BPM控件)設定為唯讀
        });

        //必填欄位
        validateMsg = {
            AttachListValue: '<%= PageLangs.Get("eform044_AttachLis","請附加原留停表單") %>',
            dtpBackDateValue: '<%= PageLangs.Get("eform044_BackDateValue","復職日期必填") %>',
            CocodeNameValue: '<%= PageLangs.Get("eform044_CocodeNameValue","請選擇復職公司別") %>',
            BackDeptnoValue: '<%= PageLangs.Get("eform044_BackDeptnoValue","請選擇復職部門") %>',
            ddlBackDutyTypeValue: '<%= PageLangs.Get("eform044_BackDutyTypeValue","請選擇復職職務類別") %>',
            ddlBackDutyNoValue: '<%= PageLangs.Get("eform044_ddlBackDutyNoValue","請選擇復職職稱") %>',

            };
        valueText = {
            titleFolioText: '<%= PageLangs.Get("eform094_titleFolioText", "留職停薪復職申請表")%>',
        };

        document.addEventListener('DOMContentLoaded', function () {
            // 定義數字到中文職等的對應關係
            var chineseNumbers = [
                "零職等", "一職等", "二職等", "三職等", "四職等",
                "五職等", "六職等", "七職等", "八職等", "九職等",
                "十職等", "十一職等", "十二職等", "十三職等", "十四職等"
            ];

            // 獲取 select 元素
            var selectElement = document.querySelector('#ddlBackDClass select');

            // 檢查元素是否存在
            if (selectElement) {
                // 清空選項
                selectElement.innerHTML = '';
                // 添加 "請選擇.." 選項
                var defaultOption = document.createElement('option');
                defaultOption.value = ''; // 設置值為空
                defaultOption.textContent = '請選擇..'; // 設置顯示文本
                //defaultOption.disabled = true; // 禁用該選項
                //defaultOption.selected = true; // 設置為默認選中
                selectElement.appendChild(defaultOption);
                // 遍歷中文職等並創建選項
                chineseNumbers.forEach(function (text, index) {
                    var option = document.createElement('option');
                    option.value = index.toString(); // 設置值為索引
                    option.textContent = text;      // 設置顯示文本
                    selectElement.appendChild(option);
                });
            } else {
                console.error('未找到 ID 為 ddlBackDClass 的 select 元素');
            }
        });

    </script>   
</body>
</html>
