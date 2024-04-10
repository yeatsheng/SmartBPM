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
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var srv = new FRM029Service(_dbSrv);
        var processSrv = new ProcessService();
        var formName = PageLangs.Get("EFormName_029", "應用系統使用申請表");

        Title = formName;
        uceFormHeader.FormName = formName;
        uceEditReceiverUpload.BindTable = "FRM029";
        uceEditReceiverUpload.BindColumn = "ReceiverAttachFiles";
        uceEditReceiverUpload.LabelName = PageLangs.Get("EForm029_ReceiveEmployeeUpload", "接案人附加檔案");
        uceEditReceiverUpload.IsShowUploader = true;
        uceEditReceiverUpload.IsShowUploadTime = true;

        if (Request["tid"] != null)
        {
            var bpStation = GetBPstation();
            var formData = GetFormData<Form029Data>();

            hfDataTid.Value = Request["tid"].ToString();
            if (Request["pid"] != null)
            {
                hfDataPid.Value = Request["pid"].ToString();
            }
            hfJsonFormData.Value = GetJsonFormData<Form029Data>();
            hfBpStation.Value = bpStation;
            hfSetupUsageUsersDetail.Value = formData.FRM029.SetupUsageUsersDetail;

            //顯示接案人選取功能
            if (bpStation.Equals("B") || bpStation.Equals("G"))
            {
                divReceiver.Visible = true;
                if (!string.IsNullOrEmpty(hfDataPid.Value))
                {
                    divEditReceiver.Visible = true;
                }

                ccReceiver.DataSource = srv.GetReceivers(formData.APP_EFORM_COMMON.Cocode);
                ccReceiver.DataBind();

                if (bpStation.Equals("B"))
                {
                    receiverRequired.Visible = true;
                }
            }

            //顯示接案人上傳檔案欄位
            if (bpStation.Equals("G") || bpStation.Equals("Finish") || string.IsNullOrEmpty(hfDataPid.Value))
            {
                if (formData.FRM029.SystemId.Equals("007") && formData.FRM029.ApplyType.Equals("3"))
                {
                    divEditReceiverUpload.Visible = true;
                }
            }

            //顯示已處理過的接案人名字
            if (!string.IsNullOrEmpty(formData.FRM029.ReceiveEmpDetail))
            {
                divReceiver.Visible = true;

                string[] receiveEmpDetail = formData.FRM029.ReceiveEmpDetail.Split(new char[] { ';' });
                List<string> receiveEmpName = new List<string>();
                foreach (var item in receiveEmpDetail)
                {
                    receiveEmpName.Add(item.Remove(0, item.IndexOf('_') + 1));
                }
                if (bpStation.Equals("B"))
                {
                    lblReceiver.Visible = false;
                }
                else
                {
                    lblReceiver.Visible = true;
                }

                lblReceiver.InnerText = string.Join(";", receiveEmpName.ToArray());
            }

            //顯示AMS編輯區塊
            if (bpStation.Equals("F"))
            {
                if (formData.FRM029.SystemId.Equals("007"))
                {
                    if (formData.FRM029.ApplyType.Equals("3"))
                    {
                        divEditReceiverUpload.Visible = true;
                        uceEditReceiverUpload.ReadOnly = false;
                    }
                }
                else
                {
                    amsTitleRow.Visible = true;
                    amsEditRow.Visible = true;

                    acDept.DataSource = srv.GetAmsDeptData();
                    acDept.DataBind();

                    acEmp.DataSource = srv.GetUsagerData();
                    acEmp.DataBind();
                }
            }

            //顯示AMS已設定的資訊
            if (!string.IsNullOrEmpty(formData.FRM029.SetupUsageUsersDetail) && !bpStation.Equals("F"))
            {
                amsViewTitleRow.Visible = true;
            }

            // 集團董事長非A公司策略長室(00G00)的人員使用瞭解按鈕
            if (LoginUser.UserID.Equals(processSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "GROUPCHAIRMAN")))
            {
                if (!(formData.APP_EFORM_COMMON.Cocode.Equals("A")
                    && formData.APP_EFORM_COMMON.ApplyDeptNO.Equals("00G00")))
                {
                    uceFormApply.HasUnderstand = true;
                    uceFormApply.HasApprove = false;
                }
            }

            //顯示瞭解按鈕
            if (bpStation.Equals("B") || bpStation.Equals("H"))
            {
                uceFormApply.HasUnderstand = true;
            }

            if (string.IsNullOrEmpty(hfDataPid.Value))
            {
                uceFormComment.Visible = false;
            }


            if (LoginUser.UserID.Equals(processSrv.GetBPRoleUser(formData.APP_EFORM_COMMON.Cocode, "ERP_MIS")))
            {
                if (formData.FRM029.SystemId.Equals("700") || formData.FRM029.SystemId.Equals("701"))
                {
                    var isAccountingDept = srv.IsAccountingDept(formData.APP_EFORM_COMMON.Cocode, formData.APP_EFORM_COMMON.ApplyDeptNO, formData.APP_EFORM_COMMON.ApplyEmpNo);
                    if (!isAccountingDept)
                    {
                        //會簽人員關卡 且 簽核人為 ERP主管 且 系統名稱 = (ERP會計系統(700) 或 ERP出納系統(701)) 且 申請人員部門非財會單位
                        //顯示提示訊息
                        lblNotAccoutingDeptTip.Visible = true;
                    }
                }
            }
        }

        // 多國語處理
        InitializeLang();
    }

    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        //系統負責單位
        acDept.Columns[0].Title = PageLangs.Get("EForm029_Dept", acDept.Columns[0].Title);

        //使用人員名單
        acEmp.Columns[0].Title = PageLangs.Get("EmpNo", acEmp.Columns[0].Title);
        acEmp.Columns[1].Title = PageLangs.Get("EForm_empname", acEmp.Columns[1].Title);
        acEmp.Columns[2].Title = PageLangs.Get("EForm_CoSign_empnamee", acEmp.Columns[2].Title);

        //接案人
        ccReceiver.Columns[0].Title = PageLangs.Get("EmpNo", ccReceiver.Columns[0].Title);
        ccReceiver.Columns[1].Title = PageLangs.Get("EForm_empname", ccReceiver.Columns[1].Title);
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title>應用系統使用申請表</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1,maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link href="../../style/eForm/all.css" rel="stylesheet">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script> 
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script type="text/javascript">
        //系統負責單位選取後動作
        function acDeptClientSelectedValueChanged(e, row, text) {
            TOPCO.showLoading();
            var deptNo = row.DEPTNO;
            $.ajax({
                type: 'Get',
                url: '../../Handlers/eForm029.ashx?DateFormat=text&method=GetAmsSystem&deptno=' + deptNo,
                success: function (result) {

                    try {

                        if (result.indexOf('errorMessage') < 0) {
                            var $thAcSysName = $('#thAcSysName');
                            $thAcSysName.html(TOPCO.convertToHTML(result));
                            TOPCO.showLoading(false);
                            return;
                        }

                        //當handler處理過程中如果有例外錯誤，BPM會接手回傳對應格式錯誤資訊，這部分也可以自己try catch後自訂
                        var data = JSON.parse(result);
                        if (typeof (JSON.parse(result)) == 'object') {
                            alert(data.errorMessage);
                            TOPCO.showLoading(false);
                            return;
                        }

                    } catch (e) {
                        console.log(result);
                    }

                    TOPCO.showLoading(false);
                },
                error: function (jqXHR, textStatus, errorThrown) {
                    TOPCO.showLoading(false);
                    alert(queryFormError);
                }
            });
        }

        function acDeptClientTextDelValue(object, e) {
            var changedText = $(object).val();

            if (changedText == "" || changedText == undefined) {
                var $thAcSysName = $('#thAcSysName');
                $thAcSysName.html("<select class='form-select' style='width: 100%; height: 27pt;'></select>");
                $("#acDept_txt_Value").val("");
            }
        }
    </script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" FormName="應用系統使用申請表" ReadOnly="true"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="C" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <br>

                    <div class="row TBborder justify-content-end">
                        <div class="col-6 ContentB">
                            <div class="col"></div>
                            <div class="col">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="rblUseYN" id="rbApply" value="0" checked disabled>
                                    <label class="form-check-label" for="rbApply"><%=PageLangs.Get("EForm029_UseYN_0", "申請")%></label>
                                </div>
                            </div>
                        </div>
                        <div class="col-6 ContentB">
                            <div class="col">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="rblUseYN" id="rbCancel" value="1" disabled>
                                    <label class="form-check-label" for="rbCancel"><%=PageLangs.Get("EForm029_UseYN_1", "取消")%></label>
                                </div>
                            </div>
                            <div class="col"></div>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm029_SystemName", "系統名稱")%>
                        </div>
                        <div class="col-10 ContentA BrText AlignL">
                            <label id="lblSystemName"></label>
                            <label class="font-red ml-2" id="lblNotAccoutingDeptTip" runat="server" visible="false"><%=PageLangs.Get("EForm029_NotAccoutingDeptTip", "(申請人員的部門非財會部門)")%></label>
                        </div>
                    </div>

                    <div class="row TBborder is007" style="display: none;">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm029_ApplyType", "申請類別")%>
                        </div>
                        <div class="col-10 ContentA BrText AlignL">
                            <label id="lblApplyType"></label>
                        </div>
                    </div>

                    <div id="divApplyTypeContent" runat="server" class="is007"></div>

                    <div class="row TBborder not007">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm029_UserNo", "使用者代號")%>
                        </div>
                        <div class="col-10 ContentA BrText AlignL">
                            <label id="lblUserNo"></label>
                        </div>
                    </div>

                    <div class="row TBborder not007" id="defaultInstalSoftWare">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm029_InstalSoftWare", "安裝新軟體")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbNeedless" value="Needless" checked disabled>
                                    <label class="form-check-label" for="rbNeedless"><%=PageLangs.Get("EForm029_InstalSoftWare_Needless", "不需要")%></label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbTaipeiERP" value="TaipeiERP" disabled>
                                    <label class="form-check-label" for="rbTaipeiERP"><%=PageLangs.Get("EForm029_InstalSoftWare_TaipeiERP", "台北ERP")%></label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbTaipeiEIS" value="TaipeiEIS" disabled>
                                    <label class="form-check-label" for="rbTaipeiEIS"><%=PageLangs.Get("EForm029_InstalSoftWare_TaipeiEIS", "台北EIS")%></label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbotherERP" value="otherERP" disabled>
                                    <label class="form-check-label" for="rbotherERP"><%=PageLangs.Get("EForm029_InstalSoftWare_otherERP", "非台北ERP")%></label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbotherEIS" value="otherEIS" disabled>
                                    <label class="form-check-label" for="rbotherEIS"><%=PageLangs.Get("EForm029_InstalSoftWare_otherEIS", "非台北EIS")%></label>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder not007" id="coCodeTInstalSoftWare" style="display: none;">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm029_InstalSoftWare", "安裝新軟體")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="coCodeTInstalSoftWare" id="rbNeedlessT" value="Needless" checked disabled>
                                    <label class="form-check-label" for="rbNeedless"><%=PageLangs.Get("EForm029_InstalSoftWare_Needless", "不需要")%></label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="coCodeTInstalSoftWare" id="rbNeed" value="Need" disabled>
                                    <label class="form-check-label" for="rbNeed"><%=PageLangs.Get("EForm029_InstalSoftWare_Need", "需要")%></label>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder not007">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm029_MoreAccounts", "跨公司帳號")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="moreAccounts" id="rbNo" value="NO" disabled>
                                    <label class="form-check-label" for="rbNo"><%=PageLangs.Get("EForm029_MoreAccounts_NO", "不需要")%></label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="moreAccounts" id="rbYes" value="YES" disabled>
                                    <label class="form-check-label" for="rbYes"><%=PageLangs.Get("EForm029_MoreAccounts_YES", "需要")%></label>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder not007" id="divExpDate" style="display: none;">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm029_Exp", "使用期限")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box">
                                <label id="lblExpStartDate"></label>
                                <div class="symbol">&nbsp;~&nbsp;</div>
                                <label id="lblExpEndDate"></label>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder not007">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm029_UsageUsers", "使用人員名單")%>
                        </div>
                        <div class="col-10 col10-boxA">
                            <div class="col-10 ContentA">
                                <table class="table table-bordered" id="usagerTable">
                                    <thead class="table-secondary">
                                        <tr>
                                            <th><%=PageLangs.Get("EmpNo", "員工編號")%></th>
                                            <th><%=PageLangs.Get("EForm_empname", "員工姓名")%></th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder" id="divReceiver" runat="server" visible="false">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red" id="receiverRequired" runat="server" visible="false">*</span>
                            <%=PageLangs.Get("EForm029_ReceiveEmployee", "接案人")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <label id="lblReceiver" runat="server" visible="false"></label>
                            <div class="mt-3" id="divEditReceiver" runat="server" visible="false">
                                <div class="w100-btn" style="margin: 0 0 0 0;">
                                    <cc1:AutoComplete ID="ccReceiver" TextField="empnamec" ValueField="empno"
                                        runat="server" SearchField="empno,empnamec" class="yz-xform-field-wrap">
                                        <Columns>
                                            <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px"
                                                Title="工號" />
                                            <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="120px"
                                                Title="員工姓名" />
                                        </Columns>
                                    </cc1:AutoComplete>
                                    <button class="btn btn-secondary" type="button" name="btnAdd" id="btnAdd" runat="server" onclick="addReceiver();"><%= PageLangs.Get("Add1", "新增") %></button>
                                </div>
                                <div class="mt-2">
                                    <table class="table table-bordered" id="receiverTable">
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

                    <div class="row TBborder" id="divEditReceiverUpload" runat="server" visible="false">
                        <uc3:uceFormFileUpload ID="uceEditReceiverUpload" runat="server" IsShowUploader="true" ReadOnly="true" />
                    </div>

                    <div class="not007" id="divReason">
                        <h2 class="SubTitle"><%=PageLangs.Get("EForm029_ContentReason", "請簡述申請/取消的內容及理由")%></h2>
                        <div class="row TBborder ContentA BrText AlignL" style="text-align: left;">
                            <label id="lblReason"></label>
                        </div>
                    </div>
                    <br>

                    <div class="row TBborder" id="amsViewTitleRow" runat="server" visible="false">
                        <div class="col-3 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm029_Dept", "系統負責單位")%>
                        </div>
                        <div class="col-3 Title bg-gray LineR">
                            <%=PageLangs.Get("AMSsystemname", "AMS系統名稱")%>
                        </div>
                        <div class="col-6 Title bg-gray">
                            <%=PageLangs.Get("EForm029_UsageUsers", "使用人員名單")%>
                        </div>
                    </div>

                    <div class="row TBborder" id="amsTitleRow" runat="server" visible="false">
                        <div class="col-3 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm029_Dept", "系統負責單位")%>
                        </div>
                        <div class="col-3 Title bg-gray LineR">
                            <%=PageLangs.Get("AMSsystemname", "AMS系統名稱")%>
                        </div>
                        <div class="col-5 Title bg-gray LineR">
                            <%=PageLangs.Get("EForm029_UsageUsers", "使用人員名單")%>
                        </div>
                        <div class="col-1 Title bg-gray">
                            &nbsp;
                        </div>
                    </div>

                    <div class="row TBborder" id="amsEditRow" runat="server" visible="false">
                        <div class="col-3 ContentB BrText LineR">
                            <cc1:AutoComplete ID="acDept" runat="server" TextField="Dept_Name" ValueField="DeptNo"
                                SearchField="DeptNo,Dept_Name" Height="25px"
                                OnClientSelectedValueChanged="acDeptClientSelectedValueChanged" OnClientTextDelValue="acDeptClientTextDelValue">
                                <Columns>
                                    <cc1:AutoCompleteColumn BaseFieldName="Dept_Name" Title="系統負責單位" Width="80px" />
                                </Columns>
                            </cc1:AutoComplete>
                        </div>
                        <div class="col-3 ContentB BrText LineR" id="thAcSysName">
                            <select class="form-select" style="width: 100%; height: 27pt;">
                            </select>
                        </div>
                        <div class="col-5 ContentB BrText LineR">
                            <div class="w100-btn">
                                <cc1:AutoComplete ID="acEmp" runat="server" TextField="empnamec" ValueField="empno"
                                    SearchField="empno,empnamec,empnamee" Height="25px"
                                    OnClientSelectedValueChanged="function(){$('#btnSetupUsagerAdd').focus();}">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="empno" Title="員工編號" Width="80px" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="員工姓名" Width="150px" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empnamee" Title="英文姓名" Width="120px" />
                                    </Columns>
                                </cc1:AutoComplete>

                                <!-- Button trigger modal -->
                                <button class="btn btn-secondary" type="button" id="btnSetupUsagerAdd" runat="server" onclick="addSetupUsager();"><%= PageLangs.Get("Add1", "新增")%></button>
                            </div>
                            <p class="TableText font-red">
                                <%=PageLangs.Get("EForm029_ManySystem", "注意:申請多個系統須分別填寫。")%>
                            </p>
                        </div>
                        <div class="col-1 ContentA">
                            &nbsp;
                       
                        </div>
                    </div>

                    <br>

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true" />
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" />
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true" />
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                    <uc3:uceFormComment ID="uceFormComment" runat="server" />

                    <div id="divApplyTypeRemark" class="is007">
                    </div>

                    <div class="not007">
                        <h2 class="SubTitle"><%=PageLangs.Get("EForm029_Remark_1", "注意事項：")%>
                        </h2>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("EForm029_Remark_2", "1.申請/取消本表項目時，需簡述理由。")%>
                        </p>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("EForm029_Remark_8", "2.應用系統使用者密碼會由權限管理者提供。")%>
                        </p>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("EForm029_Remark_4", "3.核決權限：所屬部門-部門主管；所屬事業處-事業處主管；跨事業處/群-另會簽相關事業處主管及總經理；財會系統(申請者非財會處人員)-執行長。")%>
                        </p>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("EForm029_Remark_5", "4.權限管理者應依據核准內容，並參酌使用者實際工作需求，審慎開立相關程式之使用權限。")%>
                        </p>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("EForm029_Remark_6", "5.因職務內容調整者，請重新填表申請，各權限管理者應先刪除原使用者代號後，再重新設定，以避免重複權限。")%>
                        </p>
                        <p class="ListText font-red">
                            <%=PageLangs.Get("EForm029_Remark_7", "6.本表屬極機密文件，內容不得洩漏。")%>
                        </p>
                    </div>

                    <br>

                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                    <uc3:uceFormApply ID="uceFormApply" runat="server" />
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hfDataPid" runat="server">
                <input type="hidden" id="hfDataTid" runat="server">
                <input type="hidden" id="hfJsonFormData" runat="server">
                <input type="hidden" id="hfBpStation" runat="server">
                <input type="hidden" id="hfSetupUsageUsersDetail" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
        <label id="lblDeleteButton" style="display: none"><%=PageLangs.Get("Delete", "刪除") %></label>
        <label id="lblEmpNoCol" style="display: none"><%=PageLangs.Get("EmpNo", "員工編號") %></label>
        <label id="lblEmpNameCol" style="display: none"><%=PageLangs.Get("EForm_empname", "員工姓名") %></label>
    </form>
    <script type="text/javascript">
        $(document).ready(function () {

            validateMsg = {
                noReceiver: '<%= string.Format(PageLangs.Get("EForm_Msg_PleaseSelect","請選擇{0}!"), PageLangs.Get("EForm029_ReceiveEmployee","接案人")) %>',
                noSetupUsagers: '<%= PageLangs.Get("EForm029_Msg_AmsNoUsageUsers","的使用人員名單為必填！") %>',
                hasOffShelf: '<%= PageLangs.Get("EForm029_Msg_HasOffShelfAlert","確認主機硬體設備清單無誤廢除，已將主機撤回下架。") %>',
                sameReceiver: '<%= PageLangs.Get("EForm029_Msg_SameReceiver","接案人不允許設定為目前簽核人！") %>',
                requiredInput: '<%=PageLangs.Get("EForm_Msg_RequiredInput", "{0} : 必要輸入值欄位") %>',
                amsConfirm: '<%=PageLangs.Get("EForm029_Msg_AMSConfirm", "確認實際設定的人員是否與使用人員名單欄位相同！") %>',
                receiverConfirm: '<%=PageLangs.Get("EForm029_Msg_ReceiverConfirm", "確認無需下一位接案人設定權限！") %>',
                hasReceiver: '<%= PageLangs.Get("EForm029_Msg_HasReceiver","已選取此接案人！") %>',
                hasAmsUpdate: '<%= PageLangs.Get("EForm029_Msg_HasAmsUpdate","已有接案人更新AMS，煩請重新確認AMS設定內容！") %>'
            };
        });
    </script>
    <script src="../../scripts/eForm/eForm029.js?20231101"></script>
</body>
</html>
