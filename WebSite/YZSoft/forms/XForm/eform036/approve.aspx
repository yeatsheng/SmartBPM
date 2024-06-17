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
        var masterTable = "FRM036";
        var d1Table = "FRM036_D1";
        var d2Table = "FRM036_D2";
        var srv = new FRM036Service(_dbSrv);
        var _procSrv = new ProcessService();
        var formData = GetFormData<Form036Data>();
        var bpStation = GetBPstation();
        var groupChairman = _procSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GroupChairman"); //集董

        hidEasyFlowId.Text = srv.EasyFlowId(LoginUser);

        lblReceiveEmpName.XDataBind = lblReceiveEmpName.GetBPMBindingString(masterTable);
        lblSystemName.XDataBind = lblSystemName.GetBPMBindingString(masterTable);
        hidSystemId.XDataBind = hidSystemId.GetBPMBindingString(masterTable);
        hidFinishDate.XDataBind = hidFinishDate.GetBPMBindingString(masterTable);
        lblGist.XDataBind = lblGist.GetBPMBindingString(masterTable);
        uctRemark.XDataBind = uctRemark.GetBPMBindingString(masterTable);
        hidPlatFormName.XDataBind = hidPlatFormName.GetBPMBindingString(masterTable);
        hidReportClass.XDataBind = hidReportClass.GetBPMBindingString(masterTable);
        hidOriSignUsers.XDataBind = hidOriSignUsers.GetBPMBindingString(masterTable);
        hidOriSupervisor.XDataBind = hidOriSupervisor.GetBPMBindingString(masterTable);
        hidDestinationUserA.XDataBind = hidDestinationUserA.GetBPMBindingString(masterTable);
        tableD1.SetGridAttr(d1Table);
        hidChangeInfo.XDataBind = hidChangeInfo.GetBPMBindingString(d1Table);
        hidFormUrl.XDataBind = hidFormUrl.GetBPMBindingString(d1Table);
        hidDocSeq.XDataBind = hidDocSeq.GetBPMBindingString(d1Table);
        tableD2.SetGridAttr(d2Table);
        uctSourceData1.XDataBind = uctSourceData1.GetBPMBindingString(d2Table);
        uctSourceData.XDataBind = uctSourceData.GetBPMBindingString(d2Table);
        uctSourceDataA.XDataBind = uctSourceDataA.GetBPMBindingString(d2Table);
        hidSourceData2.XDataBind = hidSourceData2.GetBPMBindingString(d2Table);
        hidSourceData3.XDataBind = hidSourceData3.GetBPMBindingString(d2Table);
        uctChangeData1.XDataBind = uctChangeData1.GetBPMBindingString(d2Table);
        uctChangeData.XDataBind = uctChangeData.GetBPMBindingString(d2Table);
        uctChangeDataA.XDataBind = uctChangeDataA.GetBPMBindingString(d2Table);
        hidChangeData2.XDataBind = hidChangeData2.GetBPMBindingString(d2Table);
        hidChangeData3.XDataBind = hidChangeData3.GetBPMBindingString(d2Table);
        lblChangeColumnName.XDataBind = lblChangeColumnName.GetBPMBindingString(d2Table);
        hidChangeColumnType.XDataBind = hidChangeColumnType.GetBPMBindingString(d2Table);

        lblPlatFormName.HiddenExpress = string.Format("javascript('PlagFormValue',{0})", hidPlatFormName.XDataBind);
        lblFinishDate.HiddenExpress = string.Format("javascript('GetFormatDate',{0})", hidFinishDate.XDataBind);

        hidSourceData2.HiddenExpress = string.Format("javascript('SourceDataValue',{0},{1},{2})", hidSourceData2.XDataBind,hidReportClass.XDataBind,hidChangeColumnType.XDataBind);
        hidSourceData3.HiddenExpress = string.Format("javascript('SourceDataValue',{0},{1},{2})", hidSourceData3.XDataBind,hidReportClass.XDataBind,hidChangeColumnType.XDataBind);
        hidChangeData2.HiddenExpress = string.Format("javascript('ChangeDataValue',{0},{1},{2})", hidChangeData2.XDataBind,hidReportClass.XDataBind,hidChangeColumnType.XDataBind);
        hidChangeData3.HiddenExpress = string.Format("javascript('ChangeDataValue',{0},{1},{2})", hidChangeData3.XDataBind,hidReportClass.XDataBind,hidChangeColumnType.XDataBind);
        hidFormUrl.HiddenExpress = string.Format("javascript('UrlValue',{0})", hidFormUrl.XDataBind);

        //在集團董事長的前一個簽核者關卡，顯示上呈按鈕
        if (FormSetting.IsShowReportTo && bpStation.Equals("A") && LoginUser.UserID.Equals(srv.ReportToPreSigner(formData)))
        {
            uceFormApply.HasReportTo = true;
            hidIsReportToChairman.Value = "NO"; //送件的狀態判斷，送件略過集董
        }
        hidGroupChairman.Value = groupChairman;

        if (Request["tid"] != null)
        {
            hidBpStation.Value = bpStation ;
            //C關卡MIS主管後才顯示接案人區塊
            if (bpStation.Equals("C"))
            {
                divCStation.Visible = true;
                spanReceiver.Visible = true;
                divCReceiver.Visible = true;
                atcReceiver.DataSource = srv.GetReceivers(formData.APP_EFORM_COMMON.Cocode);
                atcReceiver.DataBind();
            }

            if (bpStation.Equals("D"))
            {
                divCStation.Visible = true;
                lblReceiveEmpName.Visible = true;
                //接案人關卡系統類別=日週報系統 且 日/週報欄位=(日報 或 建越工程日誌)，才呈現確認異動資料區塊
                if (formData.FRM036.SystemId.Equals("3") && new List<string> { "1", "3" ,"4"}.Any(x => formData.FRM036.ReportClass == x))
                    divDReceiver.Visible = true;
            }
            if (bpStation.Equals("FINISH") || bpStation.Equals(""))
            {
                divCStation.Visible = true;
                lblReceiveEmpName.Visible = true;
            }
            //顯示瞭解按鈕
            if (new List<string> { "I", "C", "E", "F", "D" }.Any(x => bpStation == x))
            {
                uceFormApply.HasUnderstand = true;
            }
        }

        //先呼叫一次假的API，避免後面確認異動資料過久
        //if (bpStation.Equals("D") && formData.FRM036.SystemId.Equals("3"))
        //{
        //    if (formData.APP_EFORM_COMMON.Cocode.Equals("Z"))
        //        srv.ChangeZReportMerge();
        //    else
        //        srv.ChangeReportMerge();
        //}

        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
        // 多國語處理
        InitializeLang();
    }
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        uceFormHeader.FormName = PageLangs.Get("EFormName_036", "資料異動申請單");
        ucSelectCoSign.DialogBtnText = PageLangs.Get("EForm005_staff unit", "會簽幕僚單位");

        foreach (AutoCompleteColumn column in atcReceiver.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm036_{0}", column.BaseFieldName), column.Title);
        }
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform036.min.js?20240617001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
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
                            <%=PageLangs.Get("EForm036_FinishDate", "需求完成日")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblFinishDate" runat="server"></aspxform:XLabel>
                             <aspxform:XTextBox ID="hidFinishDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div id="divCStation" runat="server" visible="false">
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span id="spanReceiver" class="font-red" runat="server" visible="false">*</span>
                                <%=PageLangs.Get("EForm031_ReceiveEmp", "接案人")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblReceiveEmpName" runat="server" Visible="false"></aspxform:XLabel>
                                <div id="divCReceiver" class="row" runat="server" visible="false">
                                    <div class="col-12">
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
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-12 mt-2">
                                        <div class="row">
                                            <div class="col-6"><span class="font-red"><%=PageLangs.Get("eform031_ReceiveEmpExp", "請負責的MIS主管，選擇接案人！")%></span></div>
                                        </div>
                                    </div>
                                    <div class="col-8 mt-2">
                                        <div class="row">
                                            <div class="col-6">
                                                <table class="table table-bordered d-none" id="receiverTable">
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
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                             <%=PageLangs.Get("EForm031_Gist", "主旨")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblGist" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm036_Remark", "原因說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctRemark" runat="server" />
                        </div>
                    </div>                   
                    <div class="mt-4">
                        <aspxform:XTextBox ID="hidPlatFormName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <aspxform:XTextBox ID="hidReportClass" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        <table class="table table-bordered d-none" id="tableD1" runat="server">
                            <thead class="table-secondary">
                                <tr class="table-warning">
                                    <td class="d-none"></td>
                                    <td>
                                        <div class="row text-start">
                                            <div class="col-12">
                                                <span class="fw-bolder"><%=PageLangs.Get("EForm036_ChangeData", "異動資料")%></span>
                                                <span id="weberpexp" class="d-none"><%=PageLangs.Get("EForm036_ChangeDataInfo", "(成本中心異動, 將提報原始及異動後之單位主管簽核)")%></span>
                                                <aspxform:XTextBox ID="hidOriSignUsers" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidOriSupervisor" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidDestinationUserA" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="d-none">
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                    <td style="padding:0px 0px 0px 0px;">
                                        <div id="divChangeInfo" class="row bg-yellow text-start fw-bolder pl-1" style = "--bs-gutter-x: 0">
                                            <div class="col-12 pt-2 pb-2">
                                                <a><aspxform:XLabel ID="lblChangeInfo" runat="server"></aspxform:XLabel></a>
                                                <aspxform:XTextBox ID="hidChangeInfo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidEasyFlowId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XTextBox ID="hidFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                <aspxform:XLabel ID="lblPlatFormName" runat="server"></aspxform:XLabel>
                                                <aspxform:XTextBox ID="hidDocSeq" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                        <table class="table table-bordered h-100" id="tableD2" runat="server">
                                            <thead class="table-secondary">
                                                <tr>
                                                    <td class="table-warning" style="width:5%;"></td>
                                                    <td class="table-warning fw-bolder text-center w-15"><%=PageLangs.Get("EForm036_ChangeColumn", "異動欄位")%></td>
                                                    <td class="table-secondary fw-bolder text-center" style="width:39%;"><%=PageLangs.Get("EForm036_OriginalData", "原始資料")%></td>
                                                    <td class="table-danger fw-bolder text-center" style="width:41%;"><%=PageLangs.Get("EForm036_ChangeData", "異動資料")%></td>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr>
                                                    <td class="bg-yellow align-middle" style="width:5%;">
                                                        <aspxform:XGridLineNo ID="gnoD2" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                                    <td class="bg-yellow w-15 align-middle">
                                                        <aspxform:XLabel ID="lblChangeColumnName" runat="server"></aspxform:XLabel>
                                                        <aspxform:XTextBox ID="hidChangeColumnType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                    </td>
                                                    <td class="align-middle" colspan="2" style="padding: 0 0 0 0 !important;width:80%;">
                                                        <table class="w-100 h-100" style="border: 0px !important;">
                                                            <tr>
                                                                <td style="width: 50%" class="table-light">
                                                                    <uc3:ucHtmlText ID="uctSourceData1" runat="server" />
                                                                </td>
                                                                <td style="width: 50%" class="bg-red">
                                                                    <uc3:ucHtmlText ID="uctChangeData1" runat="server" />
                                                                </td>
                                                            </tr>
                                                            <tr class="d-none">
                                                                <td style="width: 50%" class="table-light">
                                                                    <uc3:ucHtmlText ID="uctSourceData" runat="server" />
                                                                    <aspxform:XTextBox ID="hidSourceData2" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                </td>
                                                                <td style="width: 50%" class="bg-red">
                                                                    <uc3:ucHtmlText ID="uctChangeData" runat="server" />
                                                                    <aspxform:XTextBox ID="hidChangeData2" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="d-none">
                                                                <td style="width: 50%" class="table-light">
                                                                    <uc3:ucHtmlText ID="uctSourceDataA" runat="server" />
                                                                    <aspxform:XTextBox ID="hidSourceData3" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                </td>
                                                                <td style="width: 50%" class="bg-red">
                                                                    <uc3:ucHtmlText ID="uctChangeDataA" runat="server" />
                                                                    <aspxform:XTextBox ID="hidChangeData3" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                            </tbody>
                                            <tfoot>
                                            </tfoot>
                                        </table>
                                    </td>
                                </tr>
                            </tbody>
                            <tfoot>
                            </tfoot>
                        </table>
                    </div>
                    <div id="divDReceiver" runat="server" visible="false">
                        <div class="row TBborder mt-4">
                            <div class="col-12 ContentB bg-gray fw-bolder">
                                <%=PageLangs.Get("EForm036_ReceiveEmpProcess", "接案人處理")%>
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-12 ContentB AlignC">
                                <button id="btnChange" class="btn btn-secondary" type="button" onclick="ChangeReportData();"><%=PageLangs.Get("EForm036_SaveToExec", "確認異動資料")%></button>                        
                            </div>
                        </div>
                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm036_Result", "執行結果")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblResult" CssClass="font-red font-weight-bold" runat="server"></aspxform:XLabel>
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
                            <h2 class="SubTitle"><%=PageLangs.Get("eform011_Desc", "注意事項")%>：
                            </h2>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("EForm036_Remark_A", "1.原因說明欄請詳填修改理由。")%>
                            </p>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("EForm036_Remark_B", "2.選取表單異動時，")%><span class="fw-bolder"><%=PageLangs.Get("EForm036_Remark_C", "僅能異動自己發起且已歸檔的表單")%></span><%=PageLangs.Get("EForm036_Remark_D", "，可透過查詢功能查詢欲異動的表單，並選擇為異動資料。")%>
                            </p>
                            <p class="ListText font-red">
                                <%=PageLangs.Get("EForm036_Remark_E", "3.選取表單異動時，此資料異動申請除原應簽核人員外，另將送至原表單的簽核人員進行簽核。")%>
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
                <input type="hidden" id="hidIsReportToChairman" runat="server">
                <input type="hidden" id="hidGroupChairman" runat="server">
                <input type="hidden" id="hidPostData">
                <input type="hidden" id="hidSourceDataArr">
                <input type="hidden" id="hidChangeDataArr">
                <input type="hidden" id="hidIsSuccess">
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
            return applyDoTransaction(data);
		}

        TOPCO.FnBeforeSubmit = function (data, action) {
            return applyDoTransaction(data, action);
		}

        TOPCO.FnsReady.push(function () {
            CheckIsSignUsers();
            var frm036 = agent.FormTablesByName.FRM036.Rows[0];
            var cocode = frm036["CoCode"];
            //接案人關卡才執行取字串的部分
            if ($('#hidBpStation').val() === 'D') {
                if (cocode === 'Z')
                    GetChangeZReportData();
                else
                    GetChangeReportData();
            }
            //var master = agent.FormTablesByName.FRM036.Rows[0];
            //var systemid = master['SystemId'];
            //var systemsubid = master['ReportClass'];
            //var d2length = agent.FormTablesByName.FRM036_D2.Rows.length;
            //if (systemid === '3' && systemsubid == '4') {
            //    for (var i = 0; i < d2length; i++) {
            //        var row = agent.FormTablesByName.FRM036_D2.Rows[i];
            //        var changecolumntype = row['ChangeColumnType'];
            //        if (changecolumntype === '4' || changecolumntype === '5')
            //            $('#tableD1').find('tr #uctSourceData1_lblData:eq(' + i + ')').hide();
            //    }
            //}
        });
            validateMsg = {
                ExecSucceed: '<%= PageLangs.Get("EForm036_Msg_34","執行成功！") %>',
                ExecFailed: '<%= PageLangs.Get("EForm036_Msg_35","執行失敗！") %>',
                atcReceiverValue: '<%= PageLangs.Get("eform031_validate_atcReceiver","接案人為必填！") %>',
             };
        </script>
    </form>
</body>
</html>
