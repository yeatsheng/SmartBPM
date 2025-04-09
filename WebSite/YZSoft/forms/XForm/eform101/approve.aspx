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
        var formData = GetFormData<Form101Data>();
        hidFolio.Value = formData.APP_EFORM_COMMON.Folio;

        var masterTable = "FRM101";
        var d1Table = "FRM101_D1";
        var srv = new FRM101Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_101", "日週報缺繳月統計表");
        Title = formName;
        uceFormHeader.FormName = formName;
        var bpStation = GetBPstation();
        hfBpStation.Value = bpStation;
        if (bpStation == "C" || bpStation == "FINISH" || bpStation == "")
        {

            //僅薪資負責人C 或薪資主管FINISH 關卡或歸檔狀態顯示[匯出excel]
            XExcelDataExportButton1.Visible = true;
            XExcelDataExportButton1.ToolTip = hidFolio.Value;//匯出的檔案名稱同主旨
        }
        else {
            div1.Visible = false;
            XExcelDataExportButton1.Visible = false;
            //XExcelDataExportButton1.ToolTip = "檔案下載";
        }

        lblYM.XDataBind = lblYM.GetBPMBindingString(masterTable);
        hidSalaryKind.XDataBind = hidSalaryKind.GetBPMBindingString(masterTable);
        rblSalaryKindId.XDataBind = rblSalaryKindId.GetBPMBindingString(masterTable);
        lblSalayrName.XDataBind = lblSalayrName.GetBPMBindingString(masterTable);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);
        lblTotal.XDataBind = lblTotal.GetBPMBindingString(masterTable);
        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);
        lblRemitDeptNo.XDataBind = lblRemitDeptNo.GetBPMBindingString(d1Table);
        lblRemitDept.XDataBind = lblRemitDept.GetBPMBindingString(d1Table);
        lblRemitEmpNo.XDataBind = lblRemitEmpNo.GetBPMBindingString(d1Table);
        lblRemitEmpName.XDataBind = lblRemitEmpName.GetBPMBindingString(d1Table);
        lblAmt.XDataBind = lblAmt.GetBPMBindingString(d1Table);

        #endregion
    }


</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220608001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform101.js?20240327001"></script>
    
</head>
<body id="table1">
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <br />

                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm101_ym", "計薪年月")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <aspxform:XLabel ID="lblYM" runat="server"></aspxform:XLabel>
                                </div>

                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm101_SalaryKind", "類型")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="hidSalaryKind" runat="server" HiddenInput="true" ></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblSalaryKindId" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                <asp:ListItem Value="add" id="rblSalaryKindId_1" type="radio" name="SalaryKindOptions" Text="津貼" Selected="True" ></asp:ListItem>
                                <asp:ListItem Value="cut" id="rblSalaryKindId_2" type="radio" name="SalaryKindOptions" Text="代扣款" ></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                        </div>     

                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm101_SalayrName", "名稱")%>
                            </div>
                        <div class="col-4 ContentB">
                              <aspxform:XLabel ID="lblSalayrName" runat="server"></aspxform:XLabel>
                        </div>

                        <div class="col-2 Title bg-gray" id="div1" runat="server">
                            <%=PageLangs.Get("EForm101_batch", "批次")%>
                            </div>

<div class="col-4 ContentB">
        <aspxform:XExcelDataExportButton ID="XExcelDataExportButton1" ExportTableID="tableD1" PrintOut="true" runat=server  Text='匯出Excel'  Width="100px" DataMap="A->BPMFORMDBConnString:FRM101_D1.RemitDeptNo;B->BPMFORMDBConnString:FRM101_D1.RemitDept;C->BPMFORMDBConnString:FRM101_D1.RemitEmpNo;D->BPMFORMDBConnString:FRM101_D1.RemitEmpName;E->BPMFORMDBConnString:FRM101_D1.Amt"></aspxform:XExcelDataExportButton>
</div>
                        </div>
                    </br>

   <div >
    <table class="table table-bordered" id="tableD1" runat="server">
        <thead class="table-secondary">
            <tr>
                <th class="tg-0pky table-warning" style="padding:10px"><%= PageLangs.Get("eform101_DocSeq","序號") %></th>
                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform101_RemitDeptNo","部門代碼") %></th>
                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform101_RemitDept","部門名稱") %></th>
                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform101_RemitEmpNo","工號") %></th>
                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform101_RemitEmpName","姓名") %></th>
              <th class="tg-0pky table-danger"><%= PageLangs.Get("eform101_Amt","金額") %></th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>
                    <aspxform:XGridLineNo ID="XGridLineNo1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>                         
                <td class="tg-0pky"><uc3:ucHtmlText ID="lblRemitDeptNo" runat="server" /></td>
                <td class="tg-0pky"><uc3:ucHtmlText ID="lblRemitDept" runat="server" /></td>
                <td class="tg-0pky"><uc3:ucHtmlText ID="lblRemitEmpNo" runat="server" /></td>
                <td class="tg-0pky"><uc3:ucHtmlText ID="lblRemitEmpName" runat="server" /></td>
      <td class="tg-0pky" style="text-align: right;"><aspxform:XLabel ID="lblAmt" runat="server" ></aspxform:XLabel></td>
            </tr>
            
        </tbody>
    </table>

    <table class="table table-bordered" id="table2" runat="server">
        <tr class="table-warning">
                                <td class="tg-0pky" ><%=PageLangs.Get("eform101_Total", "合計") %></td>

                                <td class="tg-0pky table-danger Tb-middle" style="text-align: right;">
                                    <aspxform:XLabel ID="lblTotal" runat="server" class="form-control BPMelementA"></aspxform:XLabel>                                  
                                </td>
                            </tr>
        </table>
</div>
                    <div >
                        </div>

                   

                    <div class="not007">
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm101_caption", "注意事項：")%>
                        </h2>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm101_caption_1", "1、選擇津貼/代扣款, 金額只需輸入正數, 代扣會自動轉換為扣項。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm101_caption_2", "2、本表單簽核節點：預設為申請人及其上一層主管，最後由計薪人員歸檔。若需其他長官簽核請務必加選會簽人員。")%>
                        </p>
                            </div>

                    <!-- <div class="not007">
                        <p style="text-align: left">                         
                            <a href="url2" runat="server" id="downloadXLS">點此下載Excel匯入範例</a>
                        </p>
                    </div> -->
                    

                    <h2 class="SubTitle"><%=PageLangs.Get("EForm101_Remark", "備註")%></h2>
                      <aspxform:XTextBox ID="txtRemark" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>


                    
                    <div class="mt-4">
                        <!-- 各表單內容 -->
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
                    
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
                <input type="hidden" id="hidFolio" runat="server" />
                <input type="hidden" id="hfJsonFormData" runat="server">
                 <input type="hidden" id="hfBpStation" runat="server">
                <input type="hidden" id="hfFolio" runat="server">
 
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
            return approveDoTransaction(data);
		};

        TOPCO.FnBeforeSubmit = function (data) {
            
		//送件前事件
            return approveDoTransaction(data);
		};
		
        TOPCO.FnsReady.push(function () {
                debugger;
			//表單載入後事件
            var bpStation = $("#hfBpStation").val();

        });
		TOPCO.FnAfterPost = function (data) {
			//送件提交後事件              
        };
		TOPCO.FnAfterRecedeApply = function (data) {
			//退件給申請人事件  
		};	
		TOPCO.FnAfterRecedeOther = function (data) {
			//退件給非申請人事件
		};
        </script>
    </form>

    <script type="text/javascript">
        $(document).ready(function () {

            //必填欄位
            validateMsg = {

                txtYMValue: '<%= PageLangs.Get("eform101_YMValue","計薪年月必填") %>',
                rblSalaryKindIdValue: '<%= PageLangs.Get("eform101_SalaryKindIdValue","類型必填") %>',
                txtSalayrNameValue: '<%= PageLangs.Get("eform101_SalayrNameValue","名稱必填") %>',

                txtYMERROR: '<%= PageLangs.Get("eform101_txtYMERROR","請輸入有效的YYYYMM格式") %>',
                SalayrNameERROR: '<%= PageLangs.Get("eform101_SalayrNameERROR","不可包含特殊字元") %>',

                txtRemitDeptNoValue: '<%= PageLangs.Get("eform101_RemitDeptNoValue","部門代碼必填") %>',
                txtRemitDeptValue: '<%= PageLangs.Get("eform101_RemitDeptValue","部門名稱必填") %>',
                txtRemitEmpNoValue: '<%= PageLangs.Get("eform101_RemitEmpNoValue","員工編號必填") %>',
                txtRemitEmpNameValue: '<%= PageLangs.Get("eform101_RemitEmpNameValue","員工姓名必填") %>',
                txtAmtValue: '<%= PageLangs.Get("eform101_AmtValueValue","金額必填") %>',

                check1error: '<%= PageLangs.Get("eform101_check1error","excel姓名與系統姓名不一致") %>',
                check2error: '<%= PageLangs.Get("eform101_check2error","excel部門名稱與系統部門名稱不一致") %>',
                check3error: '<%= PageLangs.Get("eform101_check3error","請檢查登入公司別與明細中部門是否符合") %>',
            };
        });
    </script>
</body>
</html>
