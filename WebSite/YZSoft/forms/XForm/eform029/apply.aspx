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

        var dataTable = srv.GetFRM029_R1(LoginUser.CoCode);

        ddlSystemId.DataSource = dataTable;
        ddlSystemId.DataBind();
        for (int i = 0; i < ddlSystemId.Items.Count; i++)
        {
            ListItem item = ddlSystemId.Items[i];
            item.Attributes["ShowExpDateType"] = dataTable.Rows[i]["ShowExpDateType"].ToString();
            item.Attributes["DefaultExpMonths"] = dataTable.Rows[i]["DefaultExpMonths"].ToString();
            item.Attributes["ExpDateTitleKey"] = dataTable.Rows[i]["ExpDateTitleKey"].ToString();
            item.Attributes["MaxExpMonths"] = dataTable.Rows[i]["MaxExpMonths"].ToString();
            item.Attributes["ExpDateRequired"] = dataTable.Rows[i]["ExpDateRequired"].ToString();
            string text = string.Format("{0}{1}", "EForm029_ExpNote", dataTable.Rows[i]["SystemId"].ToString());
            item.Attributes["ExpDateTitleText"] = PageLangs.Get(text, "");
        }
        ddlSystemId.Items.Insert(0, new ListItem("", ""));

        ddlApplyType.DataSource = srv.GetFRM029_R2(LoginUser.CoCode, string.Empty);
        ddlApplyType.DataBind();
        ddlApplyType.Items.Insert(0, new ListItem("", ""));

        ccEmpList.DataSource = srv.GetUsagerData();
        ccEmpList.DataBind();

        if (Request["did"] != null)
        {
            hfTempDataDid.Value = Request["did"].ToString();
            hfIsReject.Value = "N";
        }
        else if (Request["tid"] != null)
        {
            hfDataTid.Value = Request["tid"].ToString();
            if (Request["pid"] != null)
            {
                hfDataPid.Value = Request["pid"].ToString();
            }
            hfIsReject.Value = "Y";
        }
        hfTempData.Value = GetJsonFormData<Form029Data>();
        hfIsAccounttingDept.Value = srv.IsAccountingDept(LoginUser.CoCode, LoginUser.UserDeptNo, LoginUser.UserID) ? "Y" : "N";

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
            listItem.Text = PageLangs.Get(string.Format("SA_v1_{0}", listItem.Value), listItem.Text);
        }
        ddlApplyType.Items.Insert(0, new ListItem("", ""));

        //使用期限
        btnThreeMonth.Value = PageLangs.Get("EForm029_ThreeMonth", "三個月");
        btnHalfYear.Value = PageLangs.Get("EForm175_rblAuditInterval_2", "半年");
        btnOneYear.Value = PageLangs.Get("EForm175_rblAuditInterval_3", "一年");

        //使用人員名單
        ccEmpList.Columns[0].Title = PageLangs.Get("EmpNo", ccEmpList.Columns[0].Title);
        ccEmpList.Columns[1].Title = PageLangs.Get("EForm_empname", ccEmpList.Columns[1].Title);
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

                    <div class="row TBborder justify-content-end reject-control">
                        <div class="col-6 ContentB AlignL">
                            <div class="col"></div>
                            <div class="col">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="rblUseYN" id="rbApply" value="0" checked>
                                    <label class="form-check-label" for="rbApply"><%=PageLangs.Get("EForm029_UseYN_0", "申請")%></label>
                                </div>
                            </div>
                        </div>
                        <div class="col-6 ContentB AlignL">
                            <div class="col">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="rblUseYN" id="rbCancel" value="1">
                                    <label class="form-check-label" for="rbCancel"><%=PageLangs.Get("EForm029_UseYN_1", "取消")%></label>
                                </div>
                            </div>
                            <div class="col"></div>
                        </div>
                    </div>

                    <div class="row TBborder reject-control">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm029_SystemName", "系統名稱")%>
                        </div>
                        <div class="col-10 ContentB BrText">
                            <asp:DropDownList CssClass="form-select" ID="ddlSystemId" runat="server" DataTextField="SystemName" DataValueField="SystemId"
                                onchange="changeSystemId(false);">
                            </asp:DropDownList>
                            <p class="TableText font-red" style="margin-top: 9px;"><%=PageLangs.Get("EForm029_AddNew", "注意:系統名稱為檔案系統權限時, 如果要申請跨部門權限,請會簽相關部門主管")%></p>
                        </div>
                    </div>

                    <div class="row TBborder is007 reject-control" style="display: none;">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm029_ApplyType", "申請類別")%>
                        </div>
                        <div class="col-10 ContentB BrText">
                            <asp:DropDownList CssClass="form-select" ID="ddlApplyType" runat="server" DataTextField="ApplyTypeName" DataValueField="ApplyType"
                                onchange="showApplyTypeContent();">
                            </asp:DropDownList>
                        </div>
                    </div>

                    <div id="divApplyTypeContent" runat="server" class="is007 reject-control"></div>


                    <div class="row TBborder not007 reject-control">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm029_UserNo", "使用者代號")%>
                        </div>
                        <div class="col-10 ContentB BrText">
                            <input class="form-control w-50" id="txtUserNo" maxlength="20" />
                        </div>
                    </div>

                    <div class="row TBborder not007 reject-control" id="defaultInstalSoftWare">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm029_InstalSoftWare", "安裝新軟體")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbNeedless" value="Needless" checked>
                                    <label class="form-check-label" for="rbNeedless"><%=PageLangs.Get("EForm029_InstalSoftWare_Needless", "不需要")%></label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbTaipeiERP" value="TaipeiERP">
                                    <label class="form-check-label" for="rbTaipeiERP"><%=PageLangs.Get("EForm029_InstalSoftWare_TaipeiERP", "台北ERP")%></label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbTaipeiEIS" value="TaipeiEIS">
                                    <label class="form-check-label" for="rbTaipeiEIS"><%=PageLangs.Get("EForm029_InstalSoftWare_TaipeiEIS", "台北EIS")%></label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbotherERP" value="otherERP">
                                    <label class="form-check-label" for="rbotherERP"><%=PageLangs.Get("EForm029_InstalSoftWare_otherERP", "非台北ERP")%></label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="instalSoftWareOptions" id="rbotherEIS" value="otherEIS">
                                    <label class="form-check-label" for="rbotherEIS"><%=PageLangs.Get("EForm029_InstalSoftWare_otherEIS", "非台北EIS")%></label>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder not007 reject-control" id="coCodeTInstalSoftWare" style="display: none;">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm029_InstalSoftWare", "安裝新軟體")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="coCodeTInstalSoftWare" id="rbNeedlessT" value="Needless" checked>
                                    <label class="form-check-label" for="rbNeedless"><%=PageLangs.Get("EForm029_InstalSoftWare_Needless", "不需要")%></label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="coCodeTInstalSoftWare" id="rbNeed" value="Need">
                                    <label class="form-check-label" for="rbNeed"><%=PageLangs.Get("EForm029_InstalSoftWare_Need", "需要")%></label>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row TBborder not007 reject-control">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm029_MoreAccounts", "跨公司帳號")%>
                        </div>
                        <div class="col-10 ContentB BrText">
                            <div class="col-12 tr-box">
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="moreAccounts" id="rbNo" value="NO">
                                    <label class="form-check-label" for="rbNo"><%=PageLangs.Get("EForm029_MoreAccounts_NO", "不需要")%></label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="moreAccounts" id="rbYes" value="YES">
                                    <label class="form-check-label" for="rbYes"><%=PageLangs.Get("EForm029_MoreAccounts_YES", "需要")%></label>
                                </div>
                            </div>
                            <p class="TableText font-red"><%=PageLangs.Get("EForm029_MoreAccountsNote", "注意：若是需要其他公司權限，請選擇「需要」。")%></p>
                        </div>
                    </div>

                    <div class="row TBborder not007 reject-control" id="divExpDate" style="display: none;">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm029_Exp", "使用期限")%>
                        </div>
                        <div class="col-10 ContentB BrText">
                            <div class="col-12 tr-box">
                                <div class="DateElement">
                                    <span class="datepicker-toggle">
                                        <span class="datepicker-toggle-button"></span>
                                        <input class="datepicker-input" type="date" id="cpExpStartDate" value="" defaultvalue=""
                                            onchange="expStartDateChanged();" />
                                    </span>
                                </div>
                                <div class="symbol">&nbsp;~&nbsp;</div>
                                <div class="DateElement">
                                    <span class="datepicker-toggle">
                                        <span class="datepicker-toggle-button"></span>
                                        <input class="datepicker-input" type="date" id="cpExpEndDate" value="" defaultvalue="" />
                                    </span>
                                </div>
                                &nbsp;
                                <input class="pt-1 pb-1 pl-3 pr-3 mt-1" type="button" name="btnThreeMonth" id="btnThreeMonth" runat="server" onclick="setExpDate(3);"
                                    value="三個月" />
                                &nbsp;
                                <input class="pt-1 pb-1 pl-3 pr-3 mt-1" type="button" name="btnHalfYear" id="btnHalfYear" runat="server" onclick="setExpDate(6);" value="半年" />
                                &nbsp;
                                <input class="pt-1 pb-1 pl-3 pr-3 mt-1" type="button" name="btnOneYear" id="btnOneYear" runat="server" onclick="setExpDate(12);" value="一年" />
                            </div>
                            <p id="pExpDataTip" class="TableText font-red mt-2"></p>
                        </div>
                    </div>

                    <div class="row TBborder not007 reject-control">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm029_UsageUsers", "使用人員名單")%>
                        </div>
                        <div class="col-10 ContentB BrText">
                            <div class="w100-btn">
                                <cc1:AutoComplete ID="ccEmpList" TextField="empnamec" ValueField="empno"
                                    runat="server" SearchField="empno,empnamec,empnamee" class="yz-xform-field-wrap"
                                    OnClientSelectedValueChanged="function(){$('#btnAdd').focus();}">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="100px"
                                            Title="工號" />
                                        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="120px"
                                            Title="中文姓名" />
                                    </Columns>
                                </cc1:AutoComplete>
                                &nbsp;
                                <button class="btn btn-secondary" type="button" name="btnAdd" id="btnAdd" runat="server" onclick="addUsager();"><%= PageLangs.Get("Add1", "新增") %></button>
                            </div>
                            <p class="TableText font-red"><%=PageLangs.Get("EForm029_EmpRemark", "可直接輸入員工編號或中英文姓名，並選擇使用人員")%></p>
                            <br />
                            <div>
                                <table id="usagerTable" class="table table-bordered">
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

                    <div class="not007 reject-control" id="divReason">
                        <h2 class="SubTitle"><%=PageLangs.Get("EForm029_ContentReason", "請簡述申請/取消的內容及理由")%></h2>
                        <h2 class="LeftTitle font-red"><%=PageLangs.Get("EForm029_Reuired", "* 為必填欄位")%></h2>
                        <textarea class="form-control w-100 pl-1" id="txtReason" rows="5"></textarea>
                    </div>
                    <br />

                    <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false" HasOption="false" />
                    <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false"/>
                    <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                    <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                    <uc3:uceFormComment ID="uceFormComment" runat="server" />
                    <br />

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

                    <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                    <uc3:uceFormApply ID="uceFormApply" runat="server" />
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hfTempDataDid" runat="server">
                <input type="hidden" id="hfTempData" runat="server">
                <input type="hidden" id="hfDataPid" runat="server">
                <input type="hidden" id="hfDataTid" runat="server">
                <input type="hidden" id="hfIsReject" runat="server" value = "N">
                <input type="hidden" id="hfIsAccounttingDept" runat="server" value = "N">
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
                hasUsager: '<%= PageLangs.Get("EForm029_Msg_UsageUsers","該使用人員已存在！") %>',
                noSystemName: '<%=string.Format(PageLangs.Get("EForm_Msg_PleaseSelect", "請選擇{0}!"), PageLangs.Get("EForm029_SystemName", "系統名稱"))%>',
                noApplyType: '<%=string.Format(PageLangs.Get("EForm_Msg_PleaseSelect", "請選擇{0}!"), PageLangs.Get("EForm029_ApplyType", "申請類別"))%>',
                noMoreAccounts: '<%=string.Format(PageLangs.Get("EForm_Msg_PleaseSelect", "請選擇{0}!"), PageLangs.Get("EForm029_MoreAccounts", "跨公司帳號"))%>',
                overExpEndDate: '<%=PageLangs.Get("EForm029_ExpDate", "使用期限的開始日期不得大於結束日期")%>',
                overMaxExpDate: '<%=PageLangs.Get("EForm029_OverMaxExpDate", "使用期限最長為{0}個月")%>',
                noUsageUsers: '<%=string.Format(PageLangs.Get("EForm_Msg_RequiredInput", "{0} : 必要輸入值欄位"), PageLangs.Get("EForm029_UsageUsers", "使用人員名單"))%>',
                noReason: '<%=string.Format(PageLangs.Get("EForm_Msg_RequiredInput", "{0} : 必要輸入值欄位"), PageLangs.Get("EForm029_ContentReason", "請簡述申請/取消的內容及理由"))%>',
                noExpStartDate: '<%=string.Format(PageLangs.Get("EForm_Msg_PleaseSelect", "請選擇{0}!"), PageLangs.Get("EForm029_ExpStartDate", "使用期限開始日期"))%>',
                noExpEndDate: '<%=string.Format(PageLangs.Get("EForm_Msg_PleaseSelect", "請選擇{0}!"), PageLangs.Get("EForm029_ExpEndDate", "使用期限結束日期"))%>',
                requiredInput: '<%=PageLangs.Get("EForm_Msg_RequiredInput", "{0} : 必要輸入值欄位") %>',
                virustotalAlert1: '<%=PageLangs.Get("EForm_Msg_VirustotalAlert1", "請選取Virustotal初步判定結果。") %>',
                virustotalAlert2: '<%=PageLangs.Get("EForm_Msg_VirustotalAlert2", "請附件提供Virustotal初步判定結果圖檔。") %>',
                scanAlert: '<%=PageLangs.Get("EForm029_Msg_ScanAlert", "掃描例外與掃描例外清單(檔案)請擇一填寫。") %>',
                overCopyEndDate: '<%=PageLangs.Get("EForm029_Msg_OverCopyEndDate", "資料複製作業期間的開始日期不得大於結束日期！") %>',
                overMaxCopyDate: '<%=PageLangs.Get("EForm029_Msg_OverCopyRange", "資料複製作業期間最多開放一年！") %>'
            };
        });
    </script>
    <script src="../../scripts/eForm/eForm029.js?20231030001"></script>
</body>
</html>
