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
        var masterTable = "FRM101";
        var d1Table = "FRM101_D1";
        var srv = new FRM101Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_101", "日週報缺繳月統計表");
        Title = formName;
        uceFormHeader.FormName = formName;
        var cocode = LoginUser.CoCode;
        hfLoginUserCocode.Value = cocode;


        #region BPM綁定主表資料欄位
        txtYM.XDataBind = txtYM.GetBPMBindingString(masterTable);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);


        atcRemitDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptno", Title = PageLangs.Get("eform094_ExcludeDeptNo", "部門代號") });
        atcRemitDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = PageLangs.Get("eform094_ExcludeDept", "部門名稱") });
        atcRemitDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號")});
        atcRemitDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });

        #endregion

        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);
        txtDeptno.XDataBind = txtDeptno.GetBPMBindingString(d1Table);
        txtDeptNamec.XDataBind = txtDeptNamec.GetBPMBindingString(d1Table);
        txtEmpno.XDataBind = txtEmpno.GetBPMBindingString(d1Table);
        txtEmpNamec.XDataBind = txtEmpNamec.GetBPMBindingString(d1Table);
        txtLessCnts.XDataBind = txtLessCnts.GetBPMBindingString(d1Table);
        txtLackList.XDataBind = txtLackList.GetBPMBindingString(d1Table);
        txtReport_Type.XDataBind = txtReport_Type.GetBPMBindingString(d1Table);
        #endregion

        //hidSalaryKind.HiddenExpress = string.Format("javascript('rblSalaryKindIdValueChange',{0})", rblSalaryKindId.XDataBind);


        Bind(srv);

    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM101Service srv)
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
    <script src="../../scripts/eForm/eform101.js?20251220013"></script>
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
                                <%=PageLangs.Get("EForm101_ym", "計薪年月")%>
                            </div>
                            <div class="col-10 ContentA AlignL">
                                <aspxform:XTextBox ID="txtYM" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <%=PageLangs.Get("EForm101_YYYYMM", "(格式YYYYMM)")%>
                                </div>


                        </div>
                    
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm101_SalayrName", "備註")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox id="txtRemark" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>          

                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm101_RemitDept", "單筆")%>
                            </div>
                        <div class="col-6 ContentB">
                              <cc1:AutoComplete ID="atcRemitDept" runat="server" TextField="text" SearchField="empno,empnamec,deptno,deptabbv" ValueField="deptno" OnClientSelectedValueChanged="tempRemitDept"></cc1:AutoComplete>
                       <div class="col-2 ContentA AlignL">
                            <%=PageLangs.Get("EForm101_TempAmt", "金額")%>：
                           </div>
                            <aspxform:XTextBox id="txtTempAmt" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>                             
                            <button type="button" class="btn btn-secondary" onclick="excludeDeptChange();"><%= PageLangs.Get("eform101_label_Add","查詢") %></button>
                        </div>

                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm101_batch", "批次")%>
                            </div>

                        <div class="col-2 ContentB">

                            </div>
                        </div>
                    </br>



                    <div class="col-6 TBContent">
                        <table class="table table-bordered">
                            <thead class="table-secondary">
                            <tr>
                                <th class="tg-0pky"></th>
                                <th class="tg-0pky" style="width:40%;">員工編號</th>
                                <th class="tg-0pky" style="width:40%;">員工姓名</th>
                            </tr>
                            </thead>
                            <tbody>
                            <tr class="bg-white">
                                <td class="tg-0pky">1</td>
                                <td class="tg-0pky">00000</td>
                                <td class="tg-0pky">王小明</td>
                            </tr>
                            <tr class="bg-white">
                                <td class="tg-0pky">2</td>
                                <td class="tg-0pky">00000</td>
                                <td class="tg-0pky">王小明</td>
                            </tr>
                            </tbody>
                        </table>
                    </div>
                    </br>

<div >
    <table class="table table-bordered" id="tableD1" runat="server">
        <thead class="table-secondary">
            <tr>
                <th class="tg-0pky table-warning" style="padding:10px"><%= PageLangs.Get("eform101_DocSeq","序號") %></th>
                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform101_RemitDeptNo","部門編號") %></th>
                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform101_RemitDept","部門名稱") %></th>
                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform101_RemitEmpNo","員工工號") %></th>
                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform101_RemitEmpName","員工姓名") %></th>
                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform101_RemitEmpName","缺繳篇數") %></th>
                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform101_RemitEmpName","缺繳日期") %></th>
                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform101_Amt","日/週報") %></th>
            </tr>
        </thead>
        <tbody>
            <tr class="bg-white">
                <td>
                    <aspxform:XGridLineNo ID="xgdDocSeq" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                </td>
                <td class="tg-0pky table-light" style="background-color:white">
                    <aspxform:XTextBox ID="txtDeptno" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>
                </td>
                <td class="tg-0pky table-light" style="background-color:white">
                    <aspxform:XTextBox ID="txtDeptNamec" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>
                </td>
                <td class="tg-0pky table-light" style="background-color:white">
                    <aspxform:XTextBox ID="txtEmpno" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>
                </td>
                <td class="tg-0pky table-light" style="background-color:white">
                    <aspxform:XTextBox ID="txtEmpNamec" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"></aspxform:XTextBox>
                </td>
                <td class="tg-0pky table-light" style="background-color:white; text-align: right;">
                    <aspxform:XTextBox ID="txtLessCnts" runat="server" BorderColor="#DCDCDC" BorderWidth="1" type="text" class="input-field" oninput="calculateTotal();" EnableViewState="True" Font-Underline="False" TextAlign="Right"></aspxform:XTextBox>
                </td>
                <td class="tg-0pky table-light" style="background-color:white; text-align: right;">
                    <aspxform:XTextBox ID="txtLackList" runat="server" BorderColor="#DCDCDC" BorderWidth="1" type="text" class="input-field" oninput="calculateTotal();" EnableViewState="True" Font-Underline="False" TextAlign="Right"></aspxform:XTextBox>
                </td>
                <td class="tg-0pky table-light" style="background-color:white; text-align: right;">
                    <aspxform:XTextBox ID="txtReport_Type" runat="server" BorderColor="#DCDCDC" BorderWidth="1" type="text" class="input-field" oninput="calculateTotal();" EnableViewState="True" Font-Underline="False" TextAlign="Right"></aspxform:XTextBox>
                </td>
                <td class="text-start" style="background-color:white">
                    <button class="btn btn-secondary" type="button" onclick="delD1Row(this);"><%=PageLangs.Get("Delete", "刪除") %></button>
                </td>
            </tr>

        </tbody>
    </table>
</div>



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
                <input type="hidden" id="hfLoginUserCocode" runat="server">
                <input type="hidden" id="hfJsonFormData" runat="server">
                 <input type="hidden" id="hfBpStation" runat="server">
                <input type="hidden" id="hfFolio" runat="server">
                <input type="hidden" id="hfATCDutyScript" runat="server">
                
            </div>

            <div>
                <input type="hidden" id="hfTempDataDid" runat="server">
                <input type="hidden" id="hfTempData" runat="server">
                <input type="hidden" id="hfDataPid" runat="server">
                <input type="hidden" id="hfDataTid" runat="server">
                <input type="hidden" id="hfIsReject" runat="server">
            </div>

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
		
        TOPCO.lockRejectForm();

        });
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
