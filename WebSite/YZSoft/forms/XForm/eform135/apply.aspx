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
        var masterTable = "FRM135";
        var d1Table = "FRM135_D1";
        var srv = new FRM135Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_135", "月請假時數彙總表");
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
        lbldeptabbv.XDataBind = lbldeptabbv.GetBPMBindingString(d1Table);
        lblempno.XDataBind = lblempno.GetBPMBindingString(d1Table);
        lblempnamec.XDataBind = lblempnamec.GetBPMBindingString(d1Table);
        lblABS01.XDataBind = lblABS01.GetBPMBindingString(d1Table);
        lblABS02.XDataBind = lblABS02.GetBPMBindingString(d1Table);
        lblABS18.XDataBind = lblABS18.GetBPMBindingString(d1Table);
        lblABS040.XDataBind = lblABS040.GetBPMBindingString(d1Table);
        //lblEmpNamec.XDataBind = lblEmpNamec.GetBPMBindingString(d1Table);
        //lblLessCnts.XDataBind = lblLessCnts.GetBPMBindingString(d1Table);
        //lblLackList.XDataBind = lblLackList.GetBPMBindingString(d1Table);
        //lblReport_Type.XDataBind = lblReport_Type.GetBPMBindingString(d1Table);
        //hidYearM.XDataBind = hidYearM.GetBPMBindingString(d1Table);
        //hidCoAbbv.XDataBind = hidCoAbbv.GetBPMBindingString(d1Table);

        #endregion

        //hidSalaryKind.HiddenExpress = string.Format("javascript('rblSalaryKindIdValueChange',{0})", rblSalaryKindId.XDataBind);


        Bind(srv);

    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM135Service srv)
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
    <script src="../../scripts/eForm/Base.min.js?20220624002"></script>
    <script src="../../scripts/eForm/eform135.js?20250416012"></script>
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
                                <%=PageLangs.Get("EForm135_ym", "計薪年月")%>
                            </div>
                            <div class="col-10 ContentA AlignL">
                                <aspxform:XTextBox ID="txtYm" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <%=PageLangs.Get("EForm135_YYYYMM", "(格式YYYYMM)")%>
                                <button type="button" class="btn btn-secondary" onclick="excludeDeptChange();"><%= PageLangs.Get("eform135_label_Add","查詢") %></button>
                                </div>


                        </div>
                    
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm135_Remark", "備註")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRemark" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>          

                    </br>

                    <table id="tableD1" runat="server" class="table table-bordered mt-4">
                        <thead class="table-secondary">
                            <tr>
                                 <th class="d-none" style="width: 100px;" id="thGno" runat="server"/>
                
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform135_DeptNo","部門名稱") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform135_Dept","工號") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform135_EmpNo","姓名") %></th>
<%--                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform135_EmpName","ABS040") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform135_LessCnts","ABS028") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform135_LackList","ABS048") %></th>--%>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform135_Report_Type","ABS040") %></th>
                                <th class="tg-0pky table-warning">事假</th>
                                <th class="tg-0pky table-warning">病假</th>
                                <th class="tg-0pky table-warning">婚假</th>
                                


                            </tr>
                        </thead>
                        <tbody >
                            <tr >
                                <td class="Tb-middle TBborder" style="display: none">
                                    <div>
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                    </div>
                                </td>
                                <td class="TBborder col-1 align-middle">
                                    <aspxform:XLabel ID="lbldeptabbv" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle">
                                    <aspxform:XLabel ID="lblempno" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle">
                                    <aspxform:XLabel ID="lblempnamec" runat="server" />
                                </td>



                                 <td class="TBborder col-1 align-middle">
                                    
                                          <aspxform:XLabel ID="lblABS01" name="ProductPrice" runat="server"></aspxform:XLabel>
                                 </td>
                                <td class="TBborder col-1 align-middle">
                                    
                                          <aspxform:XLabel ID="lblABS02" name="ProductPrice" runat="server"></aspxform:XLabel>
                                 </td>
                                <td class="TBborder col-1 align-middle">
                                     <aspxform:XLabel ID="lblABS18" name="ProductPrice" runat="server"></aspxform:XLabel>
                                 </td>
                                <td class="TBborder col-1 align-middle">
                                    <aspxform:XLabel ID="lblABS040" runat="server" />
                                </td>


<%--<td class="TBborder col-1 align-middle">
    <aspxform:XLabel ID="lblAbs001" runat="server" />
</td>
<td class="TBborder col-1 align-middle">
    <aspxform:XLabel ID="lblAbs002" runat="server" />
</td>
<td class="TBborder col-1 align-middle">
    <aspxform:XLabel ID="lblAbs018" runat="server" />
</td>--%>




<%--<td class="TBborder col-1 align-middle">
    <aspxform:XLabel ID="lblAbs028" runat="server" />
</td>
<td class="TBborder col-1 align-middle">
    <aspxform:XLabel ID="lblAbs048" runat="server" />
</td>
<td class="TBborder col-1 align-middle">
    <aspxform:XLabel ID="lblAbs007" runat="server" />
</td>

<td class="TBborder col-1 align-middle">
    <aspxform:XLabel ID="lblAbs003" runat="server" />
</td>
<td class="TBborder col-1 align-middle">
    <aspxform:XLabel ID="lblAbs004" runat="server" />
</td>
<td class="TBborder col-1 align-middle">
    <aspxform:XLabel ID="lblAbs019" runat="server" />
</td>--%>

                            </tr>
                        </tbody>
                    </table>







                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" IsShowUploader="true"></uc3:uceFormFileUpload>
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
                txtYMValue: '<%= PageLangs.Get("eform135_YMValue","計算年月必填") %>',
                txtYMERROR: '<%= PageLangs.Get("eform135_txtYMERROR","請輸入有效的YYYYMM格式") %>',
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
