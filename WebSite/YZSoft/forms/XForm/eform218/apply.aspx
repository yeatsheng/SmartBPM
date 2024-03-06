<%@ Page Language="C#" Inherits="BaseForm" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>


<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM218";
        var d1Table = "FRM218_D1";
        var srv = new FRM218Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_218", "薪資津貼代扣申請");
        Title = formName;
        uceFormHeader.FormName = formName;

        //登入人員
        //if (!srv.GetCreatEmp(LoginUser.CoCode, LoginUser.UserID, LoginUser.UserDeptNo))
        //{
        //    // btnAdd.Visible = false;
        //    XExcelDataImportButton2.Visible = false;
        //    downloadXLS.Visible = false;
        //}

        var preSiteURL = new Topco.DAL.ConfigService().GetSetting("PreSiteURL");
        var url = preSiteURL + "/CommonApi/api/SharedFile?FileId=/202312/161139180.xlsx&Type=BPM&FileName=BPM218薪資津貼代扣申請匯入範例.xlsx";
        downloadXLS.HRef = url;


        //DEV、UAT跟正式都上傳好了
        //https://portaldev.topco-global.com/CommonApi/api/SharedFile?FileId=/202312/161139180.xlsx&Type=BPM&FileName=BPM218薪資津貼代扣申請匯入範例.xlsx

        #region BPM綁定主表資料欄位
        txtYM.XDataBind = txtYM.GetBPMBindingString(masterTable);
        hidSalaryKind.XDataBind = hidSalaryKind.GetBPMBindingString(masterTable);
        rblSalaryKindId.XDataBind = rblSalaryKindId.GetBPMBindingString(masterTable);
        txtSalayrName.XDataBind = txtSalayrName.GetBPMBindingString(masterTable);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);
        lblTotal.XDataBind = lblTotal.GetBPMBindingString(masterTable);


        atcRemitDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptno", Title = PageLangs.Get("eform094_ExcludeDeptNo", "部門代號") });
        atcRemitDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = PageLangs.Get("eform094_ExcludeDept", "部門名稱") });
        atcRemitDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號")});
        atcRemitDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });

        #endregion

        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);
        txtAmt.XDataBind = txtAmt.GetBPMBindingString(d1Table);
        txtRemitDeptNo.XDataBind = txtRemitDeptNo.GetBPMBindingString(d1Table);
        txtRemitDept.XDataBind = txtRemitDept.GetBPMBindingString(d1Table);
        txtRemitEmpNo.XDataBind = txtRemitEmpNo.GetBPMBindingString(d1Table);
        txtRemitEmpName.XDataBind = txtRemitEmpName.GetBPMBindingString(d1Table);

        #endregion

        hidSalaryKind.HiddenExpress = string.Format("javascript('rblSalaryKindIdValueChange',{0})", rblSalaryKindId.XDataBind);
        Bind(srv);

    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM218Service srv)
    {
        atcRemitDept.DataSource = srv.GetExcludeDeptData(LoginUser.CoCode);
        atcRemitDept.DataBind();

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
    <script src="../../scripts/eForm/eform218.js?20240306001"></script>
    <style>
    /*#XExcelDataImportButton2 {
        display: none;
        //Style="display: none" 
    }*/
</style>

</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server" id="divAll">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div id="error-msg"></div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm218_ym", "計薪年月")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <aspxform:XTextBox ID="txtYM" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <%=PageLangs.Get("EForm218_YYYYMM", "(格式YYYYMM)")%>
                                </div>

                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm218_SalaryKind", "類型")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="hidSalaryKind" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblSalaryKindId" runat="server" RepeatDirection="Horizontal" >
                                <asp:ListItem Value="add" id="rblSalaryKindId_1" type="radio" name="SalaryKindOptions" Text="津貼" Selected="True" ></asp:ListItem>
                                <asp:ListItem Value="cut" id="rblSalaryKindId_2" type="radio" name="SalaryKindOptions" Text="代扣款" ></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                        </div>
                    
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm218_SalayrName", "名稱")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox id="txtSalayrName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>          

                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm218_RemitDept", "單筆")%>
                            </div>
                        <div class="col-6 ContentB">
                              <cc1:AutoComplete ID="atcRemitDept" runat="server" TextField="text" ValueField="deptno" OnClientSelectedValueChanged="tempRemitDept"></cc1:AutoComplete>
                       <div class="col-2 ContentA AlignL">
                            <%=PageLangs.Get("EForm218_TempAmt", "金額")%>：
                           </div>
                            <aspxform:XTextBox id="txtTempAmt" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>                             
                            <button type="button" class="btn btn-secondary" onclick="excludeDeptChange();"><%= PageLangs.Get("eform094_label_Add","加入") %></button>
                        </div>

                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm218_batch", "批次")%>
                            </div>

                        <div class="col-2 ContentB">
                          <button type="button" class="btn btn-secondary" onclick="ADDExcelChoose();"><%= PageLangs.Get("eform218_EXCEL_Add","匯入檔案") %></button>

                            <aspxform:XExcelDataImportButton id="XExcelDataImportButton2" runat="server" text="請選擇檔案" Style="display: none" Width="100px" ColumnCount="2" XClass="YZSoft.Forms.Field.ExcelDataImportButton" PopupWndWidth="-1" PopupWndHeight="-1" UseSubmitBehavior="False" Height="45px" DataMap="A->BPMFORMDBConnString:FRM218_D1.RemitDeptNo;B->BPMFORMDBConnString:FRM218_D1.RemitDept;C->BPMFORMDBConnString:FRM218_D1.RemitEmpNo;D->BPMFORMDBConnString:FRM218_D1.RemitEmpName;E->BPMFORMDBConnString:FRM218_D1.Amt">
          </aspxform:XExcelDataImportButton>
                            </div>
                        </div>
                    </br>

                    <div >
    <table class="table table-bordered" id="tableD1" runat="server">
        <thead class="table-secondary">
            <tr>
                <th class="tg-0pky table-warning" style="padding:10px"><%= PageLangs.Get("eform218_DocSeq","序號") %></th>
                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform218_RemitDeptNo","部門代碼") %></th>
                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform218_RemitDept","部門名稱") %></th>
                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform218_RemitEmpNo","工號") %></th>
                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform218_RemitEmpName","姓名") %></th>
                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform218_Amt","金額") %></th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>
                    <aspxform:XGridLineNo ID="xgdDocSeq" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                </td>
                <td class="tg-0pky table-light" style="background-color:white">
                    <aspxform:XTextBox ID="txtRemitDeptNo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>
                </td>
                <td class="tg-0pky table-light" style="background-color:white">
                    <aspxform:XTextBox ID="txtRemitDept" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>
                </td>
                <td class="tg-0pky table-light" style="background-color:white">
                    <aspxform:XTextBox ID="txtRemitEmpNo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>
                </td>
                <td class="tg-0pky table-light" style="background-color:white">
                    <aspxform:XTextBox ID="txtRemitEmpName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>
                </td>
                <td class="tg-0pky table-light" style="background-color:white; text-align: right;">
                    <aspxform:XTextBox ID="txtAmt" runat="server" BorderColor="#DCDCDC" BorderWidth="1" type="text" class="input-field" oninput="calculateTotal();" EnableViewState="True" Font-Underline="False" TextAlign="Right"></aspxform:XTextBox>
                </td>
                <td class="text-start" style="background-color:white">
                    <button class="btn btn-secondary" type="button" onclick="delD1Row(this);"><%=PageLangs.Get("Delete", "刪除") %></button>
                </td>
            </tr>
                        <tr class="table-warning">
                                <td class="tg-0pky" colspan="5"><%=PageLangs.Get("eform218_Total", "合計") %></td>
                                <td class="tg-0pky table-danger Tb-middle" style="text-align: right;">
                                    <aspxform:XLabel ID="lblTotal" runat="server" class="form-control BPMelementA" TextAlign="Right" ></aspxform:XLabel>    

                                </td>
                            </tr>
        </tbody>
    </table>
</div>

                    <div class="not007">
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm218_caption", "注意事項：")%>
                        </h2>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm218_caption_1", "1、選擇津貼/代扣款, 金額只需輸入正數, 代扣會自動轉換為扣項。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm218_caption_2", "2、本表單簽核節點：預設為申請人及其上一層主管，最後由計薪人員歸檔。若需其他長官簽核請務必加選會簽人員。")%>
                        </p>
                            </div>
                    <div class="not007">
                        <p style="text-align: left">                           
                            <a href="url2" runat="server" id="downloadXLS">點此下載Excel匯入範例</a>
                        </p>
                    </div>

                    <h2 class="SubTitle"><%=PageLangs.Get("EForm218_Remark", "備註")%></h2>
                    <aspxform:XTextBox ID="txtRemark" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>


                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                        </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">

        setInterval(function () {
            calculateTotal();

        }, 1000);

		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
            calculateTotal();//總計
            return applyDoTransaction(data);
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            //calculateTotal();
            return applyDoTransaction(data);
		}
		
        TOPCO.FnsReady.push(function () {
            TOPCO.lockRejectForm(); //退件後會將所有欄位(BPM控件)設定為唯讀
            calculateTotal();
		//表單載入後事件
        if (rows.length === 0 && agent.findGridFromTableName('', 'FRM218_D1') !== undefined) agent.findGridFromTableName('', 'FRM218_D1').clearBlocks();

        TOPCO.lockRejectForm();

        });
        </script>
    </form>


    <script type="text/javascript">
        $(document).ready(function () {
            //必填欄位
            validateMsg = {

                txtYMValue: '<%= PageLangs.Get("eform218_YMValue","計薪年月必填") %>',
                rblSalaryKindIdValue: '<%= PageLangs.Get("eform218_SalaryKindIdValue","類型必填") %>',
                txtSalayrNameValue: '<%= PageLangs.Get("eform218_SalayrNameValue","名稱必填") %>',

                txtYMERROR: '<%= PageLangs.Get("eform218_txtYMERROR","請輸入有效的YYYYMM格式") %>',
                SalayrNameERROR: '<%= PageLangs.Get("eform218_SalayrNameERROR","不可包含特殊字元") %>',

                txtRemitDeptNoValue: '<%= PageLangs.Get("eform218_RemitDeptNoValue","部門代碼必填") %>',
                txtRemitDeptValue: '<%= PageLangs.Get("eform218_RemitDeptValue","部門名稱必填") %>',
                txtRemitEmpNoValue: '<%= PageLangs.Get("eform218_RemitEmpNoValue","員工編號必填") %>',
                txtRemitEmpNameValue: '<%= PageLangs.Get("eform218_RemitEmpNameValue","員工姓名必填") %>',
                txtAmtValue: '<%= PageLangs.Get("eform218_AmtValueValue","金額必填") %>',

                check1error: '<%= PageLangs.Get("eform218_check1error","excel姓名與系統姓名不一致") %>',
                check2error: '<%= PageLangs.Get("eform218_check2error","excel部門名稱與系統部門名稱不一致") %>',
                check3error: '<%= PageLangs.Get("eform218_check3error","請檢查登入公司別與明細中部門是否符合") %>',
            };
        });
    </script>

</body>


</html>
