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

        acDept.DataSource = srv.GetAmsDeptData();
        acDept.DataBind();

        if (Request["tid"] != null)
        {
            hfJsonFormData.Value = GetJsonFormData<Form029Data>();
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

        //btnSetupUsagerAdd.Value = PageLangs.Get("Add1", "新增");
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
                                <input class="form-check-input" type="radio" name="rblUseYN" id="rbApply" value="0" checked>
                                <label class="form-check-label" for="rbApply">申請</label>
                            </div>
                        </div>
                        <div class="col-4">
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="rblUseYN" id="rbCancel" value="1">
                                <label class="form-check-label" for="rbCancel">取消</label>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_SystemName", "系統名稱")%>
                        </div>
                        <div class="col-10 col10-boxA">
                            <asp:DropDownList ID="ddlSystemId" runat="server" DataTextField="SystemName" DataValueField="SystemId"
                                onchange="changeSystemId();">
                            </asp:DropDownList>
                            <p class="p4-text" style="margin-top: 9px;"><%=PageLangs.Get("EForm029_AddNew", "注意:系統名稱為檔案系統權限時, 如果要申請跨部門權限,請會簽相關部門主管")%></p>
                        </div>
                    </div>

                    <div class="not007">
                        <table id="setupUsagerTable" class="table table-bordered">
                            <thead>
                                <tr>
                                    <th align="center" valign="middle" style="background-color: #F1F1F1; font-weight: normal; font-style: normal; height: 26px; width: 115px;">系統負責單位</th>
                                    <th align="center" valign="middle" style="background-color: #F1F1F1; font-weight: normal; font-style: normal; height: 26px; width: 200px;">AMS系統名稱</th>
                                    <th align="center" valign="middle" style="background-color: #F1F1F1; font-weight: normal; font-style: normal; height: 26px;">使用人員名單</th>
                                    <th>&nbsp;</th>
                                </tr>
                                <tr>
                                    <th>
                                        <cc1:AutoComplete ID="acDept" runat="server" TextField="Dept_Name" ValueField="DeptNo"
                                            SearchField="DeptNo,Dept_Name" Height="20px" Width="115px" OnClientSelectedValueChanged="acDeptClientSelectedValueChanged">
                                            <Columns>
                                                <cc1:AutoCompleteColumn BaseFieldName="Dept_Name" Title="系統負責單位" Width="80px" />
                                            </Columns>
                                        </cc1:AutoComplete>
                                    </th>
                                    <th id="thAcSysName">
                                        <select></select>
                                    </th>
                                    <th>
                                        <cc1:AutoComplete ID="acEmp" runat="server" TextField="empnamec" ValueField="empno"
                                            SearchField="empno,empnamec,empnamee" Height="20px" Width="120px">
                                            <Columns>
                                                <cc1:AutoCompleteColumn BaseFieldName="empno" Title="員工編號" Width="80px" />
                                                <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="中文姓名" Width="80px" />
                                                <cc1:AutoCompleteColumn BaseFieldName="empnamee" Title="英文姓名" Width="80px" />
                                            </Columns>
                                        </cc1:AutoComplete>
                                        &nbsp;
                                <input type="button" name="btnSetupUsagerAdd" id="btnSetupUsagerAdd" runat="server" onclick="addUsager();" />
                                        &nbsp;
                                    </th>
                                    <th>&nbsp;</th>
                                </tr>
                            </thead>
                            <tbody>
                            </tbody>
                        </table>
                    </div>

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
                <input type="hidden" id="hfJsonFormData" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
</body>
</html>
