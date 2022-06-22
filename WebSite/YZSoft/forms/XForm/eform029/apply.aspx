<%@ Page Language="C#" Inherits="BaseForm" %>

<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/uceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        var srv = new FRM029Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_029", "應用系統使用申請表");

        Title = formName;
        uceFormHeader.FormName = formName;

        var dataTable = srv.GetFRM029_R1(LoginUser.CoCode);

        ddlSystemId.DataSource = dataTable;
        ddlSystemId.DataBind();
        for (int i = 0; i < ddlSystemId.Items.Count - 1; i++)
        {
            ListItem item = ddlSystemId.Items[i];
            item.Attributes["ShowExpDateType"] = dataTable.Rows[i]["ShowExpDateType"].ToString();
            item.Attributes["DefaultExpMonths"] = dataTable.Rows[i]["DefaultExpMonths"].ToString();
            item.Attributes["ExpDateTitleKey"] = dataTable.Rows[i]["ExpDateTitleKey"].ToString();
            item.Attributes["MaxExpMonths"] = dataTable.Rows[i]["MaxExpMonths"].ToString();
        }
        ddlSystemId.Items.Insert(0, new ListItem("", ""));

        ddlApplyType.DataSource = srv.GetFRM029_R2(LoginUser.CoCode, string.Empty);
        ddlApplyType.DataBind();
        ddlApplyType.Items.Insert(0, new ListItem("", ""));

        ccEmpList.DataSource = srv.GetUsagerData(LoginUser.CoCode);
        ccEmpList.DataBind();

        acDept.DataSource = srv.GetAmsDeptData();
        acDept.DataBind();

        // 多國語處理
        InitializeLang();
    }

    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        //系統名稱
        ddlSystemId.Items.Remove(string.Empty);
        foreach (ListItem listItem in ddlSystemId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("SN{0}", listItem.Value), listItem.Text);
        }
        ddlSystemId.Items.Insert(0, new ListItem("", ""));

        //申請類別
        ddlApplyType.Items.Remove(string.Empty);
        foreach (ListItem listItem in ddlApplyType.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("SA{0}", listItem.Value), listItem.Text);
        }
        ddlApplyType.Items.Insert(0, new ListItem("", ""));

        //系統名稱的申請/取消
        foreach (ListItem listItem in rblUseYN.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm029_UseYN_{0}", listItem.Value), listItem.Text);
        }

        //安裝新軟體的選項
        //foreach (ListItem listItem in rblInstalSoftWare.Items)
        //{
        //    listItem.Text = PageLangs.Get(string.Format("EForm029_InstalSoftWare_{0}", listItem.Value), listItem.Text);
        //}

        //跨公司帳號的選項
        foreach (ListItem listItem in rblMoreAccounts.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm029_MoreAccounts_{0}", listItem.Value), listItem.Text);
        }

        //使用人員名單
        foreach (AutoCompleteColumn column in ccEmpList.Columns)
        {
            column.Title = PageLangs.Get(string.Format("ChineseName", column.BaseFieldName), column.Title);
        }

        //使用人員名單列表
        //gvEmpList.Columns[1].HeaderText = PageLangs.Get("EmpNo", "員工編號");
        //gvEmpList.Columns[2].HeaderText = PageLangs.Get("EForm_empname", "員工姓名");

        btnAdd.Value = PageLangs.Get("Add1", "新增");
        btnThreeMonth.Value = PageLangs.Get("EForm029_ThreeMonth", "三個月");
        btnHalfYear.Value = PageLangs.Get("EForm175_rblAuditInterval_2", "半年");
        btnOneYear.Value = PageLangs.Get("EForm175_rblAuditInterval_3", "一年");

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
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="C" ReadOnly="false"></uc3:uceFormApplyInfoHR>

                    <br />

                    <div class="row">
                        <div class="col-2B">
                            申請作業
                        </div>
                        <div class="col-10">
                            <div class="tr-box">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="rblUseYN" id="rbApply1" value="0">
                                    <label class="form-check-label" for="rbNeedless">申請</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="rblUseYN" id="rbCancel1" value="1">
                                    <label class="form-check-label" for="rbTaipeiERP">取消</label>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row align-items-center">
                        <div class="col-2">
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="rblUseYN" id="rbApply" value="0">
                                <label class="form-check-label" for="rbNeedless">申請</label>
                            </div>
                        </div>
                        <div class="col-2">
                            <div class="form-check form-check-inline">
                                <input class="form-check-input" type="radio" name="rblUseYN" id="rbCancel" value="1">
                                <label class="form-check-label" for="rbTaipeiERP">取消</label>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <aspxform:XRadioButtonList ID="rblUseYN" runat="server" RepeatDirection="Horizontal" RepeatLayout="Flow"
                            Height="35" Style="margin-top: 10px;">
                            <asp:ListItem Value="0" Selected="True" style="display: inline;">申請</asp:ListItem>
                            <asp:ListItem Value="1" style="display: inline; margin-left: 10%">取消</asp:ListItem>
                        </aspxform:XRadioButtonList>
                    </div>

                    <div class="row">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_SystemName", "系統名稱")%>
                        </div>
                        <div class="col-10 col10-boxA">
                            <aspxform:XDropDownList ID="ddlSystemId" runat="server" DataTextField="SystemName" DataValueField="SystemId"
                                onchange="changeSystemId();">
                            </aspxform:XDropDownList>
                            <p class="p4-text" style="margin-top: 9px;"><%=PageLangs.Get("EForm029_AddNew", "注意:系統名稱為檔案系統權限時, 如果要申請跨部門權限,請會簽相關部門主管")%></p>
                        </div>
                    </div>

                    <div class="row is007" style="display: none;">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_ApplyType", "申請類別")%>
                        </div>
                        <div class="col-10">
                            <aspxform:XDropDownList ID="ddlApplyType" runat="server" DataTextField="ApplyTypeName" DataValueField="ApplyType"
                                onchange="showApplyTypeContent();">
                            </aspxform:XDropDownList>
                        </div>
                    </div>

                    <div id="divApplyTypeContent" runat="server" class="is007"></div>


                    <div class="row not007">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_UserNo", "使用者代號")%>
                        </div>
                        <div class="col-10">
                            <aspxform:XTextBox ID="txtUserNo" runat="server" CssClass="w-25" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row not007" id="defaultInstalSoftWare">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_InstalSoftWare", "安裝新軟體")%>
                        </div>
                        <div class="col-10 col10-boxB">
                            <div class="tr-box">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbNeedless" value="Needless">
                                    <label class="form-check-label" for="rbNeedless">不需要</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbTaipeiERP" value="TaipeiERP">
                                    <label class="form-check-label" for="rbTaipeiERP">台北ERP</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbTaipeiEIS" value="TaipeiEIS">
                                    <label class="form-check-label" for="rbTaipeiEIS">台北EIS</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbotherERP" value="otherERP">
                                    <label class="form-check-label" for="rbotherERP">非台北ERP</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbotherEIS" value="otherEIS">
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
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbNeedlessT" value="Needless">
                                    <label class="form-check-label" for="rbNeedless">不需要</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbNeed" value="Need">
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
                            <div class="form-check form-check-inline">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="moreAccounts" id="rbNo" value="NO">
                                    <label class="form-check-label" for="rbNo">不需要</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="moreAccounts" id="rbYes" value="YES">
                                    <label class="form-check-label" for="rbYes">需要</label>
                                </div>
                            </div>
                            <p class="p4-text"><%=PageLangs.Get("EForm029_MoreAccountsNote", "注意：若是需要其他公司權限，請選擇「需要」。")%></p>
                        </div>
                    </div>

                    <div class="row not007">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_MoreAccounts", "跨公司帳號")%>
                        </div>
                        <div class="col-10 col10-boxA">
                            <aspxform:XRadioButtonList ID="rblMoreAccounts" runat="server" RepeatDirection="Horizontal" RepeatLayout="Table"
                                Height="25" CssClass="w-100" Style="display: table-cell; margin-top: 6px;">
                                <asp:ListItem Value="NO">不需要</asp:ListItem>
                                <asp:ListItem Value="YES">需要</asp:ListItem>
                            </aspxform:XRadioButtonList>
                            <p class="p4-text"><%=PageLangs.Get("EForm029_MoreAccountsNote", "注意：若是需要其他公司權限，請選擇「需要」。")%></p>
                        </div>
                    </div>

                    <div class="row not007" id="divExpDate" style="display: none;">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_Exp", "使用期限")%>
                        </div>
                        <div class="col-10 col10-boxA">
                            <div class="col-10 col10-boxB">
                                <input type="date" id="cpExpStartDate" value="" defaultvalue="" onchange="expStartDateChanged();" />
                                <div class="symbol">&nbsp;~&nbsp;</div>
                                <input type="date" id="cpExpEndDate" value="" defaultvalue="" />
                                &nbsp;
                                <input type="button" name="btnThreeMonth" id="btnThreeMonth" runat="server" onclick="setExpDate(3);"
                                    value="三個月" />
                                &nbsp;
                                <input type="button" name="btnHalfYear" id="btnHalfYear" runat="server" onclick="setExpDate(6);" value="半年" />
                                &nbsp;
                                <input type="button" name="btnOneYear" id="btnOneYear" runat="server" onclick="setExpDate(12);" value="一年" />
                            </div>
                            <p class="p4-text"><%=PageLangs.Get("EForm029_ExpNote", "注意：VPN帳號權限最長六個月，最短不限制。")%></p>
                        </div>
                    </div>

                    <div class="row not007">
                        <div class="col-2B">
                            <%=PageLangs.Get("EForm029_UsageUsers", "使用人員名單")%>
                        </div>
                        <div class="col-10 col10-boxA">
                            <div class="col-10">
                                <cc1:AutoComplete ID="ccEmpList" TextField="empnamec" ValueField="empno"
                                    runat="server" SearchField="empno,empnamec,empnamee" class="yz-xform-field-wrap"
                                    OnClientSelectedValueChanged="function(){$('#btnAdd').focus();}">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px"
                                            Title="工號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="100px"
                                            Title="中文姓名" />
                                    </Columns>
                                </cc1:AutoComplete>
                                &nbsp;
                                <input type="button" name="btnAdd" id="btnAdd" runat="server" onclick="addUsager();" />
                                &nbsp;
                                <p class="p4-text"><%=PageLangs.Get("EForm029_EmpRemark", "可直接輸入員工編號或中英文姓名，並選擇使用人員")%></p>
                            </div>
                            <div class="col-10">
                                <table id="usagerTable" class="table table-bordered">
                                    <thead>
                                        <tr>
                                            <th>&nbsp;</th>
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

                    <div id="divReason" class="not007">
                        <h2 class="p2-text">請簡述申請/取消的內容及理由</h2>
                        <aspxform:XTextBox ID="txtReason" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="5"></aspxform:XTextBox>
                    </div>
                    <br />

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false" />
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                    <br />

                    <div id="divApplyTypeRemark" class="is007">
                    </div>

                    <div class="not007">
                        <h2 class="p2-text"><%=PageLangs.Get("EForm029_Remark_1", "注意事項：")%>
                        </h2>
                        <p class="p4-text">
                            <%=PageLangs.Get("EForm029_Remark_2", "1.申請/取消本表項目時，需簡述理由。")%>
                        </p>
                        <p class="p4-text">
                            <%=PageLangs.Get("EForm029_Remark_3", "2.應用系統使用者密碼請勿與網路使用者密碼相同。")%>
                        </p>
                        <p class="p4-text">
                            <%=PageLangs.Get("EForm029_Remark_4", "3.核決權限：所屬部門-部門主管；所屬事業處-事業處主管；跨事業處/群-另會簽相關事業處主管及總經理；財會系統(申請者非財會處人員)-執行長。")%>
                        </p>
                        <p class="p4-text">
                            <%=PageLangs.Get("EForm029_Remark_5", "4.權限管理者應依據核准內容，並參酌使用者實際工作需求，審慎開立相關程式之使用權限。")%>
                        </p>
                        <p class="p4-text">
                            <%=PageLangs.Get("EForm029_Remark_6", "5.因職務內容調整者，請重新填表申請，各權限管理者應先刪除原使用者代號後，再重新設定，以避免重複權限。")%>
                        </p>
                        <p class="p4-text">
                            <%=PageLangs.Get("EForm029_Remark_7", "6.本表屬極機密文件，內容不得洩漏。")%>
                        </p>
                    </div>

                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                    <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    <label id="hasUsager" style="display: none;"><%=PageLangs.Get("EForm029_Msg_UsageUsers", "該使用人員已存在！")%></label>
                </div>
            </section>
            <footer>
            </footer>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
    <script type="text/javascript">
        //範例
        TOPCO.doApprove = function () {//送件前事件
            setValue();
            return TOPCO.baseApprove();//把要處理的事情處理完後，最後再呼叫這個
        }

        TOPCO.doSaveDraft = function () {//暫存前事件
            setValue();
            return TOPCO.baseSaveDraft();//把要處理的事情處理完後，最後再呼叫這個
        }

        function setValue() {
            TOPCO.setFormValue('FRM029', 'JobNo', '00253');//單筆範例

            var userList = [];
            userList.push({ CoCode: 'A', EmpNo: '04076', EmpNamec: 'AAA' });//屬性名稱要與資料表名稱一致
            userList.push({ CoCode: 'A', EmpNo: '04077', EmpNamec: 'BBB' });
            TOPCO.setFormValues('FRM029_D1', userList);//多筆範例
        }
    </script>
</body>
</html>
