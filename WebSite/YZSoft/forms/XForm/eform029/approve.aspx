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
        var formName = PageLangs.Get("EFormName_029", "應用系統使用申請表");

        Title = formName;
        uceFormHeader.FormName = formName;

        if (Request["tid"] != null)
        {
            hfDataTid.Value = Request["tid"].ToString();
            hfDataPid.Value = Request["pid"].ToString();
            hfJsonFormData.Value = GetJsonFormData<Form029Data>();

            var bpStation = GetBPstation();
            var formData = GetFormData<Form029Data>();

            if (bpStation.Equals("B"))
            {
                divReceiver.Visible = true;
                ddlReceiver.DataSource = srv.GetReceivers(formData.APP_EFORM_COMMON.Cocode);
                ddlReceiver.DataBind();
                ddlReceiver.Items.Insert(0, new ListItem("", ""));
            }

            if (bpStation.Equals("F"))
            {
                divSetupUsagerTable.Visible = true;
                acDept.DataSource = srv.GetAmsDeptData();
                acDept.DataBind();

                acEmp.DataSource = srv.GetUsagerData(LoginUser.CoCode);
                acEmp.DataBind();

                acAms2.DataSource=srv.GetAmsSystemData("00251");
                acAms2.DataBind();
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
        //系統名稱的申請/取消
        //foreach (ListItem listItem in rblUseYN.Items)
        //{
        //    listItem.Text = PageLangs.Get(string.Format("EForm029_UseYN_{0}", listItem.Value), listItem.Text);
        //}

        //安裝新軟體的選項
        //foreach (ListItem listItem in rblInstalSoftWare.Items)
        //{
        //    listItem.Text = PageLangs.Get(string.Format("EForm029_InstalSoftWare_{0}", listItem.Value), listItem.Text);
        //}

        //跨公司帳號的選項
        //foreach (ListItem listItem in rblMoreAccounts.Items)
        //{
        //    listItem.Text = PageLangs.Get(string.Format("EForm029_MoreAccounts_{0}", listItem.Value), listItem.Text);
        //}

        //使用人員名單
        //foreach (AutoCompleteColumn column in ccEmpList.Columns)
        //{
        //    column.Title = PageLangs.Get(string.Format("ChineseName", column.BaseFieldName), column.Title);
        //}

        //使用人員名單列表
        //gvEmpList.Columns[1].HeaderText = PageLangs.Get("EmpNo", "員工編號");
        //gvEmpList.Columns[2].HeaderText = PageLangs.Get("EForm_empname", "員工姓名");

        btnSetupUsagerAdd.Value = PageLangs.Get("Add1", "新增");
    }
</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title>應用系統使用申請表</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eForm029.js"></script>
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
                    <br />

                    <div class="row justify-content-center">
                        <div class="col-4">
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="rblUseYN" id="rbApply" value="0" checked disabled>
                                <label class="form-check-label" for="rbApply">申請</label>
                            </div>
                        </div>
                        <div class="col-4">
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="rblUseYN" id="rbCancel" value="1" disabled>
                                <label class="form-check-label" for="rbCancel">取消</label>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_SystemName", "系統名稱")%>
                        </div>
                        <div class="col-10 col10-boxA">
                            <label id="lblSystemName"></label>
                        </div>
                    </div>

                    <div class="row is007" style="display: none;">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_ApplyType", "申請類別")%>
                        </div>
                        <div class="col-10">
                            <label id="lblApplyType"></label>
                        </div>
                    </div>

                    <div id="divApplyTypeContent" runat="server" class="is007"></div>

                    <div class="row not007">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_UserNo", "使用者代號")%>
                        </div>
                        <div class="col-10">
                            <label id="lblUserNo"></label>
                        </div>
                    </div>

                    <div class="row not007" id="defaultInstalSoftWare">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_InstalSoftWare", "安裝新軟體")%>
                        </div>
                        <div class="col-10 col10-boxB">
                            <div class="tr-box">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbNeedless" value="Needless" checked disabled>
                                    <label class="form-check-label" for="rbNeedless">不需要</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbTaipeiERP" value="TaipeiERP" disabled>
                                    <label class="form-check-label" for="rbTaipeiERP">台北ERP</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbTaipeiEIS" value="TaipeiEIS" disabled>
                                    <label class="form-check-label" for="rbTaipeiEIS">台北EIS</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbotherERP" value="otherERP" disabled>
                                    <label class="form-check-label" for="rbotherERP">非台北ERP</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbotherEIS" value="otherEIS" disabled>
                                    <label class="form-check-label" for="rbotherEIS">非台北EIS</label>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row not007" id="coCodeTInstalSoftWare" style="display: none;">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_InstalSoftWare", "安裝新軟體")%>
                        </div>
                        <div class="col-10 col10-boxB">
                            <div class="tr-box">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="coCodeTInstalSoftWare" id="rbNeedlessT" value="Needless" checked disabled>
                                    <label class="form-check-label" for="rbNeedless">不需要</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="coCodeTInstalSoftWare" id="rbNeed" value="Need" disabled>
                                    <label class="form-check-label" for="rbNeed">需要</label>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row not007" id="divMoreAccounts">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_MoreAccounts", "跨公司帳號")%>
                        </div>
                        <div class="col-10 col10-boxA">
                            <div class="tr-box">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="moreAccounts" id="rbNo" value="NO" disabled>
                                    <label class="form-check-label" for="rbNo">不需要</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="moreAccounts" id="rbYes" value="YES" disabled>
                                    <label class="form-check-label" for="rbYes">需要</label>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row not007" id="divExpDate" style="display: none;">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_Exp", "使用期限")%>
                        </div>
                        <div class="col-10 col10-boxA">
                            <div class="col-10 col10-boxB">
                                <label id="lblExpStartDate"></label>
                                <div class="symbol">&nbsp;~&nbsp;</div>
                                <label id="lblExpEndDate"></label>
                            </div>
                        </div>
                    </div>

                    <div class="row not007">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_UsageUsers", "使用人員名單")%>
                        </div>
                        <div class="col-10 col10-boxA">
                            <div class="col-10">
                                <table id="usagerTable" class="table table-bordered">
                                    <thead>
                                        <tr>
                                            <th align="center" valign="middle" style="background-color: #F1F1F1; font-weight: normal; font-style: normal; height: 26px;">員工編號</th>
                                            <th align="center" valign="middle" style="background-color: #F1F1F1; font-weight: normal; font-style: normal; height: 26px;">員工姓名</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>

                    <div class="row" id="divReceiver" runat="server" visible="false">
                        <div class="col-2B">
                            <span class="txt_red">*</span>
                            <%=PageLangs.Get("EForm029_ReceiveEmployee", "接案人")%>
                        </div>
                        <div class="col-10">
                            <asp:DropDownList ID="ddlReceiver" runat="server" DataTextField="empnamec" DataValueField="empno">
                            </asp:DropDownList>
                            <label id="lblReceiver" style="display: none;"></label>
                        </div>
                    </div>

                    <div id="divReason" class="not007">
                        <h2 class="p2-text">請簡述申請/取消的內容及理由</h2>
                        <div class="row" style="text-align: left;">
                            <label id="lblReason" style="text-wrap: normal; white-space: nowrap;"></label>
                        </div>
                    </div>
                    <br />

                    <div class="row not007" id="divSetupUsagerTable" runat="server" visible="false">
                        <table id="setupUsagerTable" class="table table-bordered">
                            <thead>
                                <tr>
                                    <th align="center" valign="middle" style="background-color: #F1F1F1; font-weight: normal; font-style: normal; height: 26px;">系統負責單位</th>
                                    <th align="center" valign="middle" style="background-color: #F1F1F1; font-weight: normal; font-style: normal; height: 26px;">AMS系統名稱</th>
                                    <th align="center" valign="middle" style="background-color: #F1F1F1; font-weight: normal; font-style: normal; height: 26px;">使用人員名單</th>
                                    <th>&nbsp;</th>
                                </tr>
                                <tr>
                                    <th>
                                        <div class="row" style="border: none;">
                                            <cc1:AutoComplete ID="acDept" runat="server" TextField="Dept_Name" ValueField="DeptNo"
                                                SearchField="DeptNo,Dept_Name" Height="25px" OnClientSelectedValueChanged="acDeptClientSelectedValueChanged">
                                                <Columns>
                                                    <cc1:AutoCompleteColumn BaseFieldName="Dept_Name" Title="系統負責單位" Width="80px" />
                                                </Columns>
                                            </cc1:AutoComplete>
                                            <cc1:AutoComplete ID="acAms2" runat="server" TextField="Sys_Name" ValueField="Sys_Name"
                                                SearchField="Sys_Name" Height="25px">
                                                <Columns>
                                                    <cc1:AutoCompleteColumn BaseFieldName="Sys_Name" Title="系統名稱" Width="250px" />
                                                </Columns>
                                            </cc1:AutoComplete>
                                        </div>
                                    </th>
                                    <th>
                                        <div class="row" style="border: none;" id="thAcSysName">
                                            <select style="width: 100%; height: 28px;"></select>
                                        </div>
                                    </th>
                                    <th>
                                        <div class="row" style="border: none;">
                                            <div class="col-6">
                                                <cc1:AutoComplete ID="acEmp" runat="server" TextField="empnamec" ValueField="empno"
                                                    SearchField="empno,empnamec,empnamee" Height="25px"
                                                    OnClientSelectedValueChanged="function(){$('#btnSetupUsagerAdd').focus();}">
                                                    <Columns>
                                                        <cc1:AutoCompleteColumn BaseFieldName="empno" Title="員工編號" Width="80px" />
                                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="中文姓名" Width="80px" />
                                                        <cc1:AutoCompleteColumn BaseFieldName="empnamee" Title="英文姓名" Width="80px" />
                                                    </Columns>
                                                </cc1:AutoComplete>
                                            </div>
                                            <div class="col">
                                                <input type="button" name="btnSetupUsagerAdd" id="btnSetupUsagerAdd" runat="server" onclick="addSetupUsager();" />
                                            </div>
                                            <div class="col-5">
                                                <p class="p4-text"><%=PageLangs.Get("EForm029_ManySystem", "注意:申請多個系統須分別填寫。")%></p>
                                            </div>
                                        </div>
                                    </th>
                                    <th>&nbsp;</th>
                                </tr>
                            </thead>
                            <tbody>
                            </tbody>
                        </table>
                    </div>

                    <br />

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true" />
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" />
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true" />
                    <uc3:uceFormComment ID="uceFormComment" runat="server" />
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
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
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
    <script type="text/javascript">
        $(document).ready(function () {

            validateMsg = {
                noReceiver: '<%= string.Format(PageLangs.Get("EForm_Msg_PleaseSelect","請選擇{0}!"), PageLangs.Get("EForm029_ReceiveEmployee","接案人")) %>',
                noSetupUsagers: '<%= PageLangs.Get("EForm029_Msg_EForm029_UsageUsers","的使用人員名單為必填！") %>'
            };
        });
    </script>
</body>
</html>
