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
        var formName = PageLangs.Get("EFormName1_101", "日週報缺繳月統計表");
        Title = formName;
        uceFormHeader.FormName = formName;
        var cocode = LoginUser.CoCode;
        hfLoginUserCocode.Value = cocode;
        var CoAbbv = LoginUser.CoAbbv;
        hfLoginUserCoAbbv.Value = CoAbbv;
        #region BPM綁定主表資料欄位
        txtYm.XDataBind = txtYm.GetBPMBindingString(masterTable);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);


        //atcRemitDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptno", Title = PageLangs.Get("eform094_ExcludeDeptNo", "部門代號") });
        //atcRemitDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = PageLangs.Get("eform094_ExcludeDept", "部門名稱") });
        //atcRemitDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號")});
        //atcRemitDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });

        #endregion

        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);
        lblDeptno.XDataBind = lblDeptno.GetBPMBindingString(d1Table);
        lblDeptNamec.XDataBind = lblDeptNamec.GetBPMBindingString(d1Table);
        lblEmpno.XDataBind = lblEmpno.GetBPMBindingString(d1Table);
        lblEmpNamec.XDataBind = lblEmpNamec.GetBPMBindingString(d1Table);
        lblLessCnts.XDataBind = lblLessCnts.GetBPMBindingString(d1Table);
        lblLackList.XDataBind = lblLackList.GetBPMBindingString(d1Table);
        lblReport_Type.XDataBind = lblReport_Type.GetBPMBindingString(d1Table);
        hidYearM.XDataBind = hidYearM.GetBPMBindingString(d1Table);
        hidCoAbbv.XDataBind = hidCoAbbv.GetBPMBindingString(d1Table);
        //txtDeptno.XDataBind = txtDeptno.GetBPMBindingString(d1Table);
        //txtDeptNamec.XDataBind = txtDeptNamec.GetBPMBindingString(d1Table);
        //txtEmpno.XDataBind = txtEmpno.GetBPMBindingString(d1Table);
        //txtEmpNamec.XDataBind = txtEmpNamec.GetBPMBindingString(d1Table);
        //txtLessCnts.XDataBind = txtLessCnts.GetBPMBindingString(d1Table);
        //txtLackList.XDataBind = txtLackList.GetBPMBindingString(d1Table);
        //txtReport_Type.XDataBind = txtReport_Type.GetBPMBindingString(d1Table);
        #endregion

        //hidSalaryKind.HiddenExpress = string.Format("javascript('rblSalaryKindIdValueChange',{0})", rblSalaryKindId.XDataBind);


        Bind(srv);

    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM101Service srv)
    {
        //atcRemitDept.DataSource = srv.GetExcludeDeptData(LoginUser.CoCode);
        //atcRemitDept.DataBind();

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
    <script src="../../scripts/eForm/eform101.js?20250416001"></script>
    <style>
        /*.dynamic-width {
  min-width: 100px;*/      /* 最小寬度 */
  /*max-width: 300px;*/      /* 最大寬度 */
  /*white-space: nowrap;*/   /* 防止換行 */
  /*overflow: hidden;*/      /* 超出隱藏 */
  /*text-overflow: ellipsis;*/ /* 超出以 ... 顯示 */
/*}*/


.dynamic-width {
    min-width: 100px;
    max-width: none;          /* 不限制最大寬度 */
    white-space: normal;      /* 允許換行 */
    overflow: visible;        /* 顯示全部內容 */
    text-overflow: initial;   /* 取消省略號 */
    white-space: normal;
    word-break: break-word;
    overflow-wrap: break-word;

}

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
                                <aspxform:XTextBox ID="txtYm" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <%=PageLangs.Get("EForm101_YYYYMM", "(格式YYYYMM)")%>
                                <button type="button" class="btn btn-secondary" onclick="excludeDeptChangeTEST();"><%= PageLangs.Get("eform101_label_Add","查詢") %></button>
                                </div>


                        </div>
                    
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm101_Remark", "備註")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRemark" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>          

                    </br>


                    <table id="tableD1" runat="server" style="table-layout: fixed; width: 100%;">

                        <thead class="table-secondary">
            <tr>
                <th class="d-none" style="width: 100px;" id="thGno" runat="server" />
                <th class="tg-0pky table-warning" style="display: none"><%= PageLangs.Get("eform101_Cocoabbv","公司別中文") %></th>
                <th class="tg-0pky table-warning" style="display: none"><%= PageLangs.Get("eform101_yearMM","年月") %></th>

                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform101_DeptNo","部門編號") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform101_Dept","部門名稱") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform101_EmpNo","員工工號") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform101_EmpName","員工姓名") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform101_LessCnts","缺繳篇數") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform101_LackList","缺繳日期") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform101_Report_Type","日/週報") %></th>
            </tr>
        </thead>
                        <tbody >
                            <tr >
                                <td class="Tb-middle TBborder" style="display: none">
                                    <div>
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                    </div>
                                </td>
                                <td class="TBborder align-middle dynamic-width">
                                    <aspxform:XLabel ID="lblDeptno" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder align-middle dynamic-width">
                                    <aspxform:XLabel ID="lblDeptNamec" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder align-middle dynamic-width">
                                    <aspxform:XLabel ID="lblEmpno" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder align-middle dynamic-width">
                                    <aspxform:XLabel ID="lblEmpNamec" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder align-middle dynamic-width">
                                    <aspxform:XLabel ID="lblLessCnts" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder align-middle dynamic-width">
                                    <aspxform:XLabel ID="lblLackList" runat="server"></aspxform:XLabel>
                                </td>
                                <td class="TBborder align-middle dynamic-width">
                                    <aspxform:XLabel ID="lblReport_Type" runat="server"></aspxform:XLabel>
                                    <aspxform:XTextBox ID="hidYearM" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    <aspxform:XTextBox ID="hidCoAbbv" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                </td>
                            </tr>
                        </tbody>
                    </table>







                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" IsShowUploader="true"></uc3:uceFormFileUpload>
<%--                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>--%>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                        </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>

            <div>
                <input type="hidden" id="hfLoginUserCocode" runat="server">
                <input type="hidden" id="hfLoginUserCoAbbv" runat="server">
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



		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
            return applyDoTransaction(data);
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return applyDoTransaction(data);
		}
		
        TOPCO.FnsReady.push(function () {
            //表單載入後事件
            TOPCO.lockRejectForm(); //退件後會將所有欄位(BPM控件)設定為唯讀

		


        });
        </script>
    </form>


    <script type="text/javascript">
        $(document).ready(function () {
            //必填欄位
            validateMsg = {
                txtYMValue: '<%= PageLangs.Get("eform101_YMValue","計算年月必填") %>',
                txtYMERROR: '<%= PageLangs.Get("eform101_txtYMERROR","請輸入有效的YYYYMM格式") %>',
            };

            var today = new Date();
            today.setMonth(today.getMonth() - 1); // 往前一個月
            var year = today.getFullYear();
            var month = today.getMonth() + 1; // JavaScript 月份是 0-11
            if (month < 10) month = "0" + month;

            var ym = year.toString() + month.toString();
            $("#<%= txtYm.ClientID %> input").val(ym); // 套用到 XTextBox
        });
    </script>

</body>


</html>
