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
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM093";
        var srv = new FRM093Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform093_FormName", "教育訓練請假申請單");
        lblTitle1.Text = PageLangs.Get("eform093_Title", "請假時間");
        lblClassTitle.InnerText = PageLangs.Get("eform093_ClassName", "課程名稱");
        lblAbsTitle.InnerText = PageLangs.Get("eform093_Abs", "請假假別");
        lblSleaveDateTitle.InnerText = PageLangs.Get("eform093_SleaveDate", "起始日期時間");
        lblEleaveDateTitle.InnerText = PageLangs.Get("eform093_EleaveDate", "截止日期時間");
        lblReasonTitle.InnerText = PageLangs.Get("eform093_Reason", "申請事由");
        lblDeferNote1.InnerText = PageLangs.Get("eform093_Desc", "注意事項：");
        lblDeferNote2.InnerText = PageLangs.Get("eform093_DeferNote1", "1.除公假之外，請附加請假當日的「請假卡」電子表單。");
        lblDeferNote3.InnerText = PageLangs.Get("eform093_DeferNote2", "2.此表單僅供「教育訓練課程」請假專用，上班出勤如需請假，請依公司規定填寫EIP「請假卡」。");

        ddlAbsCode.XDataBind = ddlAbsCode.GetBPMBindingString(masterTable);
        hidAbsName.XDataBind = hidAbsName.GetBPMBindingString(masterTable);
        hidAbsName.Express = string.Format("javascript('AbsChange',{0})", ddlAbsCode.XDataBind);
        txtReason.XDataBind = txtReason.GetBPMBindingString(masterTable);
        hidIsReportToChairman.XDataBind = hidIsReportToChairman.GetBPMBindingString(masterTable);
        hidIsReportToChairman.HiddenExpress = string.Format("javascript('IsReportToChairmanTransfer',{0})", hidIsReportToChairman.XDataBind);
        hidSleaveDate.XDataBind = hidSleaveDate.GetBPMBindingString(masterTable);
        hidEleaveDate.XDataBind = hidEleaveDate.GetBPMBindingString(masterTable);
       
        //-----課程名稱------
        atcClassNo.XDataBindText = atcClassNo.GetBPMBindingString(tableName: masterTable, colName: "ClassName");
        atcClassNo.XDataBindValue = atcClassNo.GetBPMBindingString(tableName: masterTable, colName: "ClassNo");
        ClassBind(srv);
        //-----請假假別-------------AbsName
        var Abs = srv.GetAbs();
        ddlAbsCode.Items.Add(new ListItem("", ""));
        for (int i = 0; i < Abs.Rows.Count; i++)
        {
            string AbsName = "";
            switch (Abs.Rows[i]["AbsName"].ToString())
            {
                case "公假":
                    AbsName = PageLangs.Get("eform093_Public", "公假");
                    break;
                case "特休":
                    AbsName = PageLangs.Get("eform093_Special", "特休");
                    break;
                case "事假":
                    AbsName = PageLangs.Get("eform093_Personal", "事假");
                    break;
                case "病假":
                    AbsName = PageLangs.Get("eform093_Sick", "病假");
                    break;
                case "其他":
                    AbsName = PageLangs.Get("eform093_Other", "其他");
                    break;
                default:
                    break;
            }
            ListItem listitem = new ListItem(AbsName, Abs.Rows[i]["AbsCode"].ToString());
            ddlAbsCode.Items.Add(listitem);
        }
        //--------起始/截止日期時間----------
        txtSleaveTimeH.Items.Add(new ListItem("", ""));
        txtSleaveTimeM.Items.Add(new ListItem("", ""));
        txtEleaveTimeH.Items.Add(new ListItem("", ""));
        txtEleaveTimeM.Items.Add(new ListItem("", ""));
        for (int i = 0; i < 24; i++)
        {
            txtSleaveTimeH.Items.Add(new ListItem(i.ToString("00"), i.ToString()));
            txtEleaveTimeH.Items.Add(new ListItem(i.ToString("00"), i.ToString()));
        }
        for (int i = 0; i < 4; i++)
        {
            txtSleaveTimeM.Items.Add(new ListItem((i * 15).ToString("00"), (i * 15).ToString()));
            txtEleaveTimeM.Items.Add(new ListItem((i * 15).ToString("00"), (i * 15).ToString()));
        }

        foreach (AutoCompleteColumn column in atcClassNo.Columns)
        {
            column.Title = PageLangs.Get(string.Format("eform093_ClassNo_{0}", column.BaseFieldName), column.Title);
        }
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void ClassBind(FRM093Service srv)
    {
        atcClassNo.DataSource = srv.GetClassNo();
        atcClassNo.DataBind();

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
    <script src="../../scripts/eForm/eform093.js?20240514002"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <div class="row TBborder mt-4">
                        <div class="col-12 Title bg-gray">
                            <aspxform:XLabel ID="lblTitle1" runat="server"></aspxform:XLabel>
                        </div>

                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <label id="lblClassTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentB BrText">
                            <div id="ClassStyle" class="w100-btn" style="width: 65%; margin: 0px;">
                                <cc1:AutoComplete ID="atcClassNo" runat="server" ValueField="id" TextField="ClassName" SearchField="ClassName,StartDateTime,EndDateTime" OnClientSelectedValueChanged="atcClassNoChange">
                                    <Columns>
                                        <cc1:AutoCompleteColumn BaseFieldName="ClassName" Title="課程名稱" Width="200px" />
                                        <cc1:AutoCompleteColumn BaseFieldName="ClassDateS" Title="課程開始時間" Width="150px" />
                                        <cc1:AutoCompleteColumn BaseFieldName="ClassDateE" Title="課程結束時間" Width="150px" />
                                    </Columns>
                                </cc1:AutoComplete>
                                 
                            </div>
                            <p class="ListText font-red" id="lblClassNo" runat="server" />
                            <aspxform:XTextBox ID="hidIsReportToChairman" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <label id="lblAbsTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentB" style="width: 15%">
                            <aspxform:XDropDownList ID="ddlAbsCode" runat="server" />
                            <aspxform:XTextBox ID="hidAbsName" runat="server" HiddenInput="true" />
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <label id="lblSleaveDateTitle" runat="server" />
                        </div>
                        <div class="col-10  ContentB">
                            <aspxform:XDateTimePicker ID="dtpSleaveDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <div class="col-3 ContentB align-middle">
                                <aspxform:XDropDownList ID="txtSleaveTimeH" runat="server" CssClass="w-10" />
                                <aspxform:XLabel ID="XLabel1" runat="server">：</aspxform:XLabel>
                                <aspxform:XDropDownList ID="txtSleaveTimeM" runat="server" CssClass="w-10" />
                                <aspxform:XTextBox ID="hidSleaveDate" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <label id="lblEleaveDateTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentB align-middle">
                            <aspxform:XDateTimePicker ID="dtpEleaveDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            <div class="col-3 ContentB align-middle">
                                <aspxform:XDropDownList ID="txtEleaveTimeH" runat="server" CssClass="w-10" />
                                <aspxform:XLabel ID="XLabel2" runat="server">：</aspxform:XLabel>
                                <aspxform:XDropDownList ID="txtEleaveTimeM" runat="server" CssClass="w-10" />
                                <aspxform:XTextBox ID="hidEleaveDate" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <label id="lblReasonTitle" runat="server" />
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtReason" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
                        </div>
                    </div>


                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <h2 class="SubTitle" id="lblDeferNote1" runat="server" />
                        <p class="ListText font-red" id="lblDeferNote2" runat="server" />
                        <p class="ListText font-red" id="lblDeferNote3" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            TOPCO.FnBeforeDraft = function (data) {
                //暫存前事件
                return applyDoTransaction(data,1);
            }

            TOPCO.FnBeforeSubmit = function (data) {
                //送件前事件
                return applyDoTransaction(data,1);
            }

            TOPCO.FnsReady.push(function () {
                //表單載入後事件
                ApplyShowUI();
                TOPCO.lockRejectForm();
            });
            validateMsg = {
                IsReportToChairman: '<%= PageLangs.Get("eform093_Validate_ImportantClass", "【重大活動，需簽核至董事長】") %>',
                NoClassValue: '<%= PageLangs.Get("eform093_Validate_Class","課程名稱為必填！") %>',
                NoAbsValue: '<%= PageLangs.Get("eform093_Validate_Time","請假假別為必填！") %>',
                NoSleaveDateValue: '<%= PageLangs.Get("eform093_Validate_SleaveDate","起始日期時間為必填！") %>',
                NoEleaveDateValue: '<%= PageLangs.Get("eform093_Validate_EleaveDate","截止日期時間為必填！") %>',
                NoReasonValue: '<%= PageLangs.Get("eform093_Validate_Reason","申請事由為必填！") %>',
                DateLateValue: '<%= PageLangs.Get("eform093_validate_DateLateValue","起始日期不可大於截止日期！") %>',
                TimeLateValue: '<%= PageLangs.Get("eform093_validate_TimeLateValue","起始時間不可大於等於截止時間！") %>',


            };
        </script>
    </form>
</body>
</html>
