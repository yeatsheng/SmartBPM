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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM031";
        var d1Table = "FRM031_D1";
        var srv = new FRM031Service(_dbSrv);
        var formData = GetFormData<Form031Data>();
        uceFormHeader.FormName = PageLangs.Get("eform031_FormName", "電腦程式需求單");

        var forward = srv.GetBpRole();
        ddlForwardBpRole.Items.Add(new ListItem("",""));
        foreach(var item in forward)
        {
            ListItem listitem = new ListItem(item.BPRoleName, item.BPRoleID);
            listitem.Attributes.Add("memberempno", item.MemberEmpNo);
            ddlForwardBpRole.Items.Add(listitem);
        }

        hidSystemId.XDataBind = hidSystemId.GetBPMBindingString(masterTable);
        lblSystemName.XDataBind = lblSystemName.GetBPMBindingString(masterTable);
        lblRequireClassName.XDataBind = lblRequireClassName.GetBPMBindingString(masterTable);
        lblFrequency.XDataBind = lblFrequency.GetBPMBindingString(masterTable);
        hidFinishDate.XDataBind = hidFinishDate.GetBPMBindingString(masterTable);
        lblGist.XDataBind = lblGist.GetBPMBindingString(masterTable);
        uctRequireList.XDataBind = uctRequireList.GetBPMBindingString(masterTable);
        uctBenefit.XDataBind = uctBenefit.GetBPMBindingString(masterTable);

        lblFinishDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidFinishDate.XDataBind);

        if (Request["tid"] != null)
        {
            hidDataTid.Value = Request["tid"].ToString();
            var bpStation = GetBPstation();
            hidBpStation.Value = bpStation;

            if (Request["pid"] != null)
            {
                hidDataPid.Value = Request["pid"].ToString();
            }

            if (bpStation.Equals("C"))
            {
                divCStation.Visible = true;
                spanReceiver.Visible = true;
                divCForward.Visible = true;
                divCReceiver.Visible = true;
            }
            if (bpStation.Equals("D"))
            {
                divCStation.Visible = true;
                lblForwardBpRoleName.Visible = true;
                lblReceiveEmpDetail.Visible = true;
                divDStation.Visible = true;
                spanDisposeList.Visible = true;
                txtDisposeList.Visible = true;
                dtpExpfinishDate.Visible = true;
                txtExpfinishHour.Visible = true;
                dtpActfinishDate.Visible = true;
                dtpDeliveryDate.Visible = true;
                divUpdateList.Visible = true;
                divAddD1Row.Visible = true;
                hidXUser.Text = LoginUser.UserID;
                hidXUserName.Text = LoginUser.UserName;
            }
            if (bpStation.Equals("E"))
            {
                divDTitle.Visible = false;
                divCStation.Visible = true;
                lblForwardBpRoleName.Visible = true;
                lblReceiveEmpDetail.Visible = true;
                divDStation.Visible = true;
                uctDisposeList.Visible = true;
                lblExpfinishDate.Visible = true;
                lblExpfinishHour.Visible = true;
                lblActfinishDate.Visible = true;
                lblDeliveryDate.Visible = true;
                divEStation.Visible = true;
                spanCheckList.Visible = true;
                spanCheckDate.Visible = true;
                txtCheckList.Visible = true;
                dtpCheckDate.Visible = true;
            }
            if (bpStation.Equals("F") || bpStation.Equals("G") || bpStation.Equals("FINISH"))
            {
                divDTitle.Visible = false;
                divCStation.Visible = true;
                lblForwardBpRoleName.Visible = true;
                lblReceiveEmpDetail.Visible = true;
                divDStation.Visible = true;
                uctDisposeList.Visible = true;
                lblExpfinishDate.Visible = true;
                lblExpfinishHour.Visible = true;
                lblActfinishDate.Visible = true;
                lblDeliveryDate.Visible = true;
                divEStation.Visible = true;
                uctCheckList.Visible = true;
                lblCheckDate.Visible = true;
                if (bpStation.Equals("G"))
                {
                    divGStation.Visible = true;
                    spanProgramManager.Visible = true;
                    divProgramManager.Visible = true;
                    divProgramManageratc.Visible = true;
                }
                if (bpStation.Equals("FINISH"))
                {
                    divGStation.Visible = true;
                    divProgramManager.Visible = true;
                    divProgramManageratc.Visible = true;
                    divProgramManagerExp.Visible = true;
                    lblProgramManagerDetail.Visible = true;
                }
            }
            if (bpStation.Equals(""))
            {
                divDTitle.Visible = false;
                divCStation.Visible = true;
                lblForwardBpRoleName.Visible = true;
                lblReceiveEmpDetail.Visible = true;
                divDStation.Visible = true;
                uctDisposeList.Visible = true;
                lblExpfinishDate.Visible = true;
                lblExpfinishHour.Visible = true;
                lblActfinishDate.Visible = true;
                lblDeliveryDate.Visible = true;
                divEStation.Visible = true;
                uctCheckList.Visible = true;
                lblCheckDate.Visible = true;
                divGStation.Visible = true;
                divProgramManager.Visible = true;
                divGStation.Visible = true;
                lblProgramManagerDetail.Visible = true;
            }

            //顯示瞭解按鈕
            if (bpStation.Equals("I") || bpStation.Equals("J") || bpStation.Equals("C") || bpStation.Equals("H") || bpStation.Equals("D") || bpStation.Equals("G"))
            {
                uceFormApply.HasUnderstand = true;
            }
        }
        atcReceiver.DataSource = srv.GetReceivers(formData.APP_EFORM_COMMON.Cocode);
        atcReceiver.DataBind();
        atcProgramManager.DataSource = srv.GetProgramManager(formData.APP_EFORM_COMMON.Cocode);
        atcProgramManager.DataBind();


        //hidDisposeList.XDataBind = hidDisposeList.GetBPMBindingString(masterTable);
        uctDisposeList.XDataBind = uctDisposeList.GetBPMBindingString(masterTable);
        hidAcceptDate.XDataBind = hidAcceptDate.GetBPMBindingString(masterTable);
        hidExpfinishDate.XDataBind = hidExpfinishDate.GetBPMBindingString(masterTable);
        hidActfinishDate.XDataBind = hidActfinishDate.GetBPMBindingString(masterTable);
        hidDeliveryDate.XDataBind = hidDeliveryDate.GetBPMBindingString(masterTable);
        txtCheckList.XDataBind = txtCheckList.GetBPMBindingString(masterTable);
        uctCheckList.XDataBind = uctCheckList.GetBPMBindingString(masterTable);
        dtpCheckDate.XDataBind = dtpCheckDate.GetBPMBindingString(masterTable);
        hidCheckDate.XDataBind = hidCheckDate.GetBPMBindingString(masterTable);
        ddlForwardBpRole.XDataBind = ddlForwardBpRole.GetBPMBindingString(masterTable);
        hidForwardBpRoleName.XDataBind = hidForwardBpRoleName.GetBPMBindingString(masterTable);
        lblForwardBpRoleName.XDataBind = lblForwardBpRoleName.GetBPMBindingString(masterTable);
        hidForwardEmpNo.XDataBind = hidForwardEmpNo.GetBPMBindingString(masterTable);
        hidMisAdminBpRoleId.XDataBind = hidMisAdminBpRoleId.GetBPMBindingString(masterTable);
        hidReceiveEmpDetail.XDataBind = hidReceiveEmpDetail.GetBPMBindingString(masterTable);
        hidProgramManager.XDataBind = hidProgramManager.GetBPMBindingString(masterTable);
        hidProgramManagerDetail.XDataBind = hidProgramManagerDetail.GetBPMBindingString(masterTable);
        txtExpfinishHour.XDataBind = txtExpfinishHour.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        hidExpfinishDateD.XDataBind = hidExpfinishDateD.GetBPMBindingString(d1Table);
        lblExpfinishHourD.XDataBind = lblExpfinishHourD.GetBPMBindingString(d1Table);
        hidActfinishDateD.XDataBind = hidActfinishDateD.GetBPMBindingString(d1Table);
        hidDeliveryDateD.XDataBind = hidDeliveryDateD.GetBPMBindingString(d1Table);
        uctUpdateList.XDataBind = uctUpdateList.GetBPMBindingString(d1Table);
        hidXUser.XDataBind = hidXUser.GetBPMBindingString(d1Table);
        hidXUserName.XDataBind = hidXUserName.GetBPMBindingString(d1Table);
        hidXDateTime.XDataBind = hidXDateTime.GetBPMBindingString(d1Table);
        hidDocSeq.XDataBind = hidDocSeq.GetBPMBindingString(d1Table);

        lblExpfinishDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidExpfinishDate.XDataBind);
        lblActfinishDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidActfinishDate.XDataBind);
        lblDeliveryDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidDeliveryDate.XDataBind);
        lblAcceptDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidAcceptDate.XDataBind);
        lblExpfinishDateD.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidExpfinishDateD.XDataBind);
        lblActfinishDateD.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidActfinishDateD.XDataBind);
        lblDeliveryDateD.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidDeliveryDateD.XDataBind);
        lblXDateTime.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidXDateTime.XDataBind);
        lblCheckDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidCheckDate.XDataBind);
        hidForwardEmpNo.Express = string.Format("javascript('ForwardValueChange',{0})", ddlForwardBpRole.XDataBind);
        hidForwardEmpNo.HiddenExpress = string.Format("javascript('ForwardValueChange',{0})", ddlForwardBpRole.XDataBind);
        ddlForwardBpRole.HiddenExpress = string.Format("javascript('EnabledatcReceiver',{0})", hidForwardEmpNo.XDataBind);
        hidForwardBpRoleName.Express = string.Format("javascript('ForwardBpRoleValueChange',{0})", ddlForwardBpRole.XDataBind);
        hidForwardBpRoleName.HiddenExpress = string.Format("javascript('ForwardBpRoleValueChange',{0})", ddlForwardBpRole.XDataBind);
        lblReceiveEmpDetail.HiddenExpress = string.Format("javascript('GetEmpName',{0})", hidReceiveEmpDetail.XDataBind);
        lblProgramManagerDetail.HiddenExpress = string.Format("javascript('GetEmpName',{0})", hidProgramManagerDetail.XDataBind);
        txtExpfinishHour.HiddenExpress = string.Format("javascript('IsNaN',{0})", txtExpfinishHour.XDataBind);


        foreach (ListItem listItem in ddlForwardBpRole.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm031_Forward_{0}", listItem.Value), listItem.Text);
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            divDTitle.Visible = false;
            uceFormComment.Visible = false;
        }
        lblHour.Text = PageLangs.Get("EForm031_Hour", "小時");
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform031_FormName", "電腦程式需求單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform031.js"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_SysClass", "系統類別")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblSystemName" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidSystemId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_Require", "需求種類")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblRequireClassName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_Frequency", "使用頻率")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblFrequency" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_FinishDate", "期望完成日")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblFinishDate" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidFinishDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_Gist", "主旨")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblGist" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_RequireList", "需求說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctRequireList" runat="server" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm031_Benefit", "效益說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctBenefit" runat="server" />                                                
                        </div>
                    </div>
                    <div id="divCStation" runat="server" visible="false">
                        <div class="row TBborder">
                            <div id="divForward" class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm031_Forward", "轉單部門")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblForwardBpRoleName" runat="server" Visible="false"></aspxform:XLabel>
                                <div id="divCForward" class="row" runat="server" visible="false">
                                    <div class="col-10">
                                        <aspxform:XDropDownList ID="ddlForwardBpRole" runat="server" CssClass="w-100"></aspxform:XDropDownList>
                                        <aspxform:XTextBox ID="hidForwardBpRoleName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XTextBox ID="hidForwardEmpNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XTextBox ID="hidMisAdminBpRoleId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </div>
                                    <div class="col-10 mt-2 text-start">
                                        <span class="font-red"><%=PageLangs.Get("eform031_ForwardExp", "如果需要轉單，請選擇轉單的部門！")%></span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span id="spanReceiver" class="font-red" runat="server" visible="false">*</span>
                                <%=PageLangs.Get("EForm031_ReceiveEmp", "接案人")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblReceiveEmpDetail" runat="server" Visible="false"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidReceiveEmpDetail" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <div id="divCReceiver" class="row" runat="server" visible="false">
                                    <div class="col-12">
                                    <%--<div class="col-8">--%>
                                        <div class="row">
                                            <div class="col-4">
                                                <cc1:AutoComplete ID="atcReceiver" TextField="empnamec" ValueField="empno"
                                                    runat="server" SearchField="empno,empnamec">
                                                    <Columns>
                                                        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px"
                                                            Title="工號" />
                                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="120px"
                                                            Title="員工姓名" />
                                                    </Columns>
                                                </cc1:AutoComplete>
                                            </div>
                                            <div class="col-2">
                                                <button class="btn btn-secondary d-none" type="button" name="btnAdd" id="btnAdd" runat="server" onclick="addReceiver();"><%= PageLangs.Get("Add1", "新增") %></button>
                                                <%--<button class="btn btn-secondary" type="button" name="btnAdd" id="btnAdd" runat="server" onclick="addReceiver();"><%= PageLangs.Get("Add1", "新增") %></button>--%>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-12 mt-2">
                                    <%--<div class="col-8 mt-2">--%>
                                        <div class="row">
                                            <div class="col-6"><span class="font-red"><%=PageLangs.Get("eform031_ReceiveEmpExp", "請負責的MIS主管，選擇接案人！")%></span></div>
                                        </div>
                                    </div>
                                    <div class="col-8 mt-2">
                                        <div class="row">
                                            <div class="col-6">
                                                <table class="table table-bordered d-none" id="receiverTable">
                                                <%--<table class="table table-bordered" id="receiverTable">--%>
                                                    <thead>
                                                        <tr>
                                                            <th>&nbsp;</th>
                                                            <th align="center" valign="middle" style="background-color: #F1F1F1; font-weight: normal; font-style: normal; height: 26px;"><%=PageLangs.Get("EmpNo", "員工編號")%></th>
                                                            <th align="center" valign="middle" style="background-color: #F1F1F1; font-weight: normal; font-style: normal; height: 26px;"><%=PageLangs.Get("EForm_empname", "員工姓名")%></th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>                  
                    <div id="divDStation" runat="server" visible="false">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span id="spanDisposeList" class="font-red" runat="server" visible="false">*</span>
                                <%=PageLangs.Get("EForm031_DisposeList", "處理與影響說明")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtDisposeList" runat="server" Rows="6" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" Visible="false"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="hidDisposeList" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <uc3:ucHtmlText ID="uctDisposeList" runat="server" Visible="false" /> 
                            </div>
                        </div>
                        <div id="divGStation" class="row TBborder" runat="server" visible="false">
                            <div class="col-2 Title bg-gray">
                                <span id="spanProgramManager" class="font-red" runat="server" visible="false">*</span>
                                <%=PageLangs.Get("EForm031_ProManager", "程式管理人")%>
                            </div>
                            <div class="col-10 ContentB">
                                <div id="divProgramManager" class="row" runat="server" visible="false">
                                    <div class="col-12 text-start">
                                        <aspxform:XLabel ID="lblProgramManagerDetail" runat="server" Visible="false"></aspxform:XLabel>
                                        <aspxform:XTextBox ID="hidProgramManager" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                        <aspxform:XTextBox ID="hidProgramManagerDetail" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </div>
                                    <div id="divProgramManageratc" class="col-6" runat="server" visible="false">
                                        <cc1:AutoComplete ID="atcProgramManager" TextField="empnamec" ValueField="empno"
                                            runat="server" SearchField="empno,empnamec">
                                            <Columns>
                                                <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px"
                                                    Title="工號" />
                                                <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="120px"
                                                    Title="員工姓名" />
                                            </Columns>
                                        </cc1:AutoComplete>
                                    </div>
                                    <div id="divProgramManagerExp" class="col-10 text-start" runat="server" visible="false">
                                        <span class="font-red"><%=PageLangs.Get("eform031_ProgramManagerExp", "如果需要轉單，請選擇轉單的對象！")%></span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-12 mt-4 text-start h5"><span><%=PageLangs.Get("EForm031_ProjectUpdate", "■  專案進度與更新歷程")%></span></div>
                        <div id="divDTitle" runat="server">
                            <div class="row TBborder">
                                <div class="col-2 Title bg-gray">
                                    <%=PageLangs.Get("EForm031_AcceptDate", "接單日期")%>
                                </div>
                                <div class="col-2 ContentB divD" style="word-break: break-all;">
                                    <aspxform:XLabel ID="lblAcceptDate" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidAcceptDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                                <div class="col-2 Title bg-gray">
                                    <%=PageLangs.Get("EForm031_ExpfinishDate", "預計完成日")%>
                                </div>
                                <div class="col-2 ContentB divD">
                                    <aspxform:XDateTimePicker ID="dtpExpfinishDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Height="40px" Visible="false" />
                                    <aspxform:XLabel ID="lblExpfinishDate" runat="server" Visible="false"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidExpfinishDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                                <div class="col-2 Title bg-gray divDhide">
                                    <%=PageLangs.Get("EForm031_ExpFinishHour", "工時估算")%>
                                </div>
                                <div class="col-2 ContentB divDhide">
                                    <aspxform:XTextBox ID="txtExpfinishHour" runat="server" CssClass="w-50" BorderColor="#DCDCDC" BorderWidth="1" Visible="false"></aspxform:XTextBox>
                                    <aspxform:XLabel ID="lblExpfinishHour" runat="server" Visible="false"></aspxform:XLabel><span class="Title"><%=PageLangs.Get("EForm031_Hour", "小時")%></span>
                                </div>
                            </div>
                            <div class="row TBborder">
                                <div class="col-2 Title bg-gray">
                                    <%=PageLangs.Get("EForm031_ActfinishDate", "實際完成日")%>
                                </div>
                                <div class="col-2 ContentB divD">
                                    <aspxform:XDateTimePicker ID="dtpActfinishDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Height="40px" Visible="false" />
                                    <aspxform:XLabel ID="lblActfinishDate" runat="server" Visible="false"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidActfinishDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                                <div class="col-2 Title bg-gray">
                                    <%=PageLangs.Get("EForm031_DeliveryDate", "交付驗收日")%>
                                </div>
                                <div class="col-2 ContentB">
                                    <aspxform:XDateTimePicker ID="dtpDeliveryDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Height="40px" Visible="false" />
                                    <aspxform:XLabel ID="lblDeliveryDate" runat="server" Visible="false"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidDeliveryDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </div>
                            </div>
                            <div id="divUpdateList" class="row TBborder" runat="server" visible="false">
                                <div class="col-2 Title bg-gray">
                                    <%=PageLangs.Get("EForm031_UpdateList", "更新說明")%>
                                </div>
                                <div class="col-10 ContentB">
                                    <aspxform:XTextBox ID="txtUpdateList" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                </div>
                            </div>
                        </div>                        
                        <div id="divAddD1Row" class="row TBborder" runat="server" visible="false">
                            <div class="col-12 mt-2 mb-2">
                                <button class="btn btn-secondary text-start" type="button" onclick="addD1Row();"><%=PageLangs.Get("EForm031_Save", "存檔")%></button>
                                <%--<button type="button" onclick="PostSave(this,false)">點我會儲存</button>--%>
                            </div>
                        </div>
                        <table class="table" id="tableD1" runat="server" dynamicarea="2,0">
                            <thead class="table-secondary">
                                <tr>
                                    <th class="d-none" style="width: 100px;" id="thGno" runat="server"></th>
                                    <th class="Title bg-gray TBborder fw-bolder">
                                        <%=PageLangs.Get("EForm031_Progress", "更新歷程")%>
                                    </th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="d-none" style="width: 100px;">
                                        <div class="Title RowStyle">
                                            <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></div>
                                    </td>
                                    <td class="pt-0 pl-0 pb-0 pr-0">
                                        <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                                <%=PageLangs.Get("EForm031_ExpfinishDate", "預計完成日")%>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblExpfinishDateD" runat="server"></aspxform:XLabel>
                                                <aspxform:XTextBox ID="hidExpfinishDateD" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                            <div class="col-2 Title bg-gray">
                                                <%=PageLangs.Get("EForm031_ExpFinishHour", "工時估算")%>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblExpfinishHourD" runat="server"></aspxform:XLabel>
                                                <aspxform:XLabel ID="lblHour" runat="server"><</aspxform:XLabel>
                                            </div>
                                        </div>
                                        <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                                <%=PageLangs.Get("EForm031_ActfinishDate", "實際完成日")%>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblActfinishDateD" runat="server"></aspxform:XLabel>
                                                <aspxform:XTextBox ID="hidActfinishDateD" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                            <div class="col-2 Title bg-gray">
                                                <%=PageLangs.Get("EForm031_DeliveryDate", "交付驗收日")%>
                                            </div>
                                            <div class="col-4 ContentB">
                                                <aspxform:XLabel ID="lblDeliveryDateD" runat="server"></aspxform:XLabel>
                                                <aspxform:XTextBox ID="hidDeliveryDateD" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <div class="row TBborder" style="border-bottom:0px;">
                                            <div class="col-2 Title bg-gray">
                                                <%=PageLangs.Get("EForm031_UpdateList", "更新說明")%>
                                            </div>
                                            <div class="col-10 ContentB">
                                                <uc3:ucHtmlText ID="uctUpdateList" runat="server" />
                                            </div>
                                        </div>
                                        <div class="row TBborder" style="border-top:0px;">
                                            <div class="col-2 Title bg-gray">
                                            </div>
                                            <div class="col-10" style="text-align-last:right;">
                                                <aspxform:XTextBox ID="hidXUser" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidXUserName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XLabel ID="lblXDateTime" CssClass="fst-italic" runat="server"></aspxform:XLabel>
                                                <aspxform:XTextBox ID="hidXDateTime" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidDocSeq" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <div class="row TBborder">
                                            <div class="col-12 ContentB bg-gray">
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                            </tfoot>
                        </table>
                    </div>
                    <div id="divEStation" runat="server" visible="false">
                        <div class="col-12 mt-4 text-start h5"><span><%=PageLangs.Get("EForm031_AcceptanceContent", "■  驗收內容")%></span></div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span id="spanCheckList" class="font-red" runat="server" visible="false">*</span>
                                <%=PageLangs.Get("EForm031_CheckList", "驗收意見")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XTextBox ID="txtCheckList" runat="server" Rows="6" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" Visible="false"></aspxform:XTextBox>
                                <uc3:ucHtmlText ID="uctCheckList" runat="server" Visible="false" />
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span id="spanCheckDate" class="font-red" runat="server" visible="false">*</span>
                                <%=PageLangs.Get("EForm031_CheckDate", "驗收日期")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XDateTimePicker ID="dtpCheckDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Visible="false" />
                                <aspxform:XLabel ID="lblCheckDate" runat="server" Visible="false"></aspxform:XLabel>
                                <aspxform:XTextBox ID="hidCheckDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>                    
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <div class="col-12">
                            <h2 class="SubTitle"><%=PageLangs.Get("eform031_Desc", "注意事項")%>：
                            </h2>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform031_Exp1", "1.請申請人員填寫需求說明，並於程式完成後，驗收時填寫驗收意見。")%>
                            </p>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("eform031_Exp2", "2.處理與影響說明，請程式設計人員詳實填寫。")%>
                            </p>
                        </div>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>                    
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidDataTid" runat="server" />
                <input type="hidden" id="hidDataPid" runat="server" />
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                return applyDoTransaction(data,'存檔');
            }

            TOPCO.FnBeforeSubmit = function (data) {
                return applyDoTransaction(data);
            }

            TOPCO.FnsReady.push(function () {
                if ($("#hidBpStation").val() == "C") {
                    $('#divForward').addClass('font-red');
                }
                if ($("#hidBpStation").val() == "D") {
                    var rows = agent.FormTablesByName['FRM031_D1'].Rows;
                    if (rows.length === 0)
                        agent.findGridFromTableName('', 'FRM031_D1').clearBlocks();
                    else {
                        $("div[id=lblExpfinishDateD]").eq(0).find('span').addClass('text-primary');
                        $("div[id=lblExpfinishHourD]").eq(0).find('span').addClass('text-primary');
                        $("div[id=lblActfinishDateD]").eq(0).find('span').addClass('text-primary');
                        $("div[id=lblDeliveryDateD]").eq(0).find('span').addClass('text-primary');
                        $("div[id=uctUpdateList_lblData]").eq(0).addClass('text-primary');

                        $('#dtpExpfinishDate input').val($("div[id=lblExpfinishDateD]").eq(0).find('span').text());
                        $('#txtExpfinishHour input').val($("div[id=lblExpfinishHourD]").eq(0).find('span').text());
                        $('#dtpActfinishDate input').val($("div[id=lblActfinishDateD]").eq(0).find('span').text());
                        $('#dtpDeliveryDate input').val($("div[id=lblDeliveryDateD]").eq(0).find('span').text());
                    }
                }
                
                if ($("#hidBpStation").val() == "E" || $("#hidBpStation").val() == "F" || $("#hidBpStation").val() == "G" || $("#hidBpStation").val() == "FINISH" || $("#hidBpStation").val() == "") {
                    $("div[id=lblExpfinishDateD]").eq(0).find('span').addClass('text-primary');
                    $("div[id=lblExpfinishHourD]").eq(0).find('span').addClass('text-primary');
                    $("div[id=lblActfinishDateD]").eq(0).find('span').addClass('text-primary');
                    $("div[id=lblDeliveryDateD]").eq(0).find('span').addClass('text-primary');
                    $("div[id=uctUpdateList_lblData]").eq(0).addClass('text-primary');
                    var now = new Date(); //當前日期
                    var today = formatInputDate(now);
                    $('#dtpCheckDate input').val(today);
                    //D接案人關卡後的關卡專案進度與更新歷程的呈現
                    $('.divD').removeClass('col-2');
                    $('.divD').addClass('col-4');
                    $('.divDhide').addClass('d-none');
                    /*$('#lblExpfinishHour span').text($("div[id=lblExpfinishHourD]").eq(0).find('span').text());*/
                }
            });

            //TOPCO.FnAfterPost = function (info) {
            //    if (info.success == true) {
            //        var bpStation = $("#hidBpStation").val();

            //        if (bpStation === "D") {
            //            SendMail();
            //        }
            //    }
            //}

            TOPCO.FnAfterSave = function (actioName, result) {
                //TODO 寄信這邊處理
                if (result.success == true) {
                    var bpStation = $("#hidBpStation").val();
                    if (bpStation === "D") {
                        SendMail();
                    }
                }
            };

            validateMsg = {
                hasReceiver: '<%= PageLangs.Get("EForm031_Msg_HasReceiver","已選取此接案人！") %>',
                d1Value: '<%= PageLangs.Get("eform031_validate_d1","預計完成日、工時估算及更新說明為必填！") %>',
                dtpExpfinishDateValue: '<%= PageLangs.Get("eform031_validate_dtpExpfinishDate","【預計完成日】不可早於【接單日期】") %>',
                dtpActfinishDateValue: '<%= PageLangs.Get("eform031_validate_dtpActfinishDate","【實際完成日】不可早於【接單日期】") %>',
                dtpDeliveryDateValue: '<%= PageLangs.Get("eform031_validate_dtpDeliveryDate","【交付驗收日】不可早於【接單日期】") %>',
                d1SameValue: '<%= PageLangs.Get("eform031_validate_d1Same","未有日期變更或更新說明") %>',
                d1NoDataValue: '<%= PageLangs.Get("eform031_validate_d1NoData","您尚未將專案進度存檔") %>',
                lblActfinishDateDValue: '<%= PageLangs.Get("eform031_validate_lblActfinishDateD","您尚未存檔【實際完成日】") %>',
                lblDeliveryDateDValue: '<%= PageLangs.Get("eform031_validate_lblDeliveryDateD","您尚未存檔【交付驗收日】") %>',
                txtDisposeListValue: '<%= PageLangs.Get("eform031_validate_txtDisposeList","處理與影響說明為必填！") %>',
                txtCheckListValue: '<%= PageLangs.Get("eform031_validate_txtCheckList","驗收意見為必填！") %>',
                dtpCheckDateValue: '<%= PageLangs.Get("eform031_validate_dtpCheckDate","驗收日期為必填！") %>',
                atcReceiverValue: '<%= PageLangs.Get("eform031_validate_atcReceiver","接案人為必填！") %>',
                atcProgramManagerValue: '<%= PageLangs.Get("eform031_validate_atcProgramManager","程式管理人為必填！") %>',
                IsNaNValue: '<%= PageLangs.Get("eform031_validate_IsNaNError","工時需為數字！") %>',
            };
        </script>
    </form>
</body>
</html>
