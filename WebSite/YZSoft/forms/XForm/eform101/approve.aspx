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




        //顯示[匯出excel]
        btnExport.Visible = true;
        btnExport.ToolTip = hidFolio.Value;//匯出的檔案名稱同主旨
        if (bpStation == "D")
        {

            ////顯示[匯出excel]
            //btnExport.Visible = true;
            //btnExport.ToolTip = hidFolio.Value;//匯出的檔案名稱同主旨
        }
        else
        {

            //btnExport.Visible = false;
            //btnExport.ToolTip = "檔案下載";
        }
        if (bpStation.Equals("D"))
        {
            uceFormApply.HasUnderstand = true;

            //if (bpStation.Equals("B"))
            //    uceFormApply.HasRemind = true;
        }


        lblYm.XDataBind = lblYm.GetBPMBindingString(masterTable);
        uctRemark.XDataBind = uctRemark.GetBPMBindingString(masterTable);


        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);
        lblDeptno.XDataBind = lblDeptno.GetBPMBindingString(d1Table);
        lblDeptNamec.XDataBind = lblDeptNamec.GetBPMBindingString(d1Table);
        lblEmpno.XDataBind = lblEmpno.GetBPMBindingString(d1Table);
        lblEmpNamec.XDataBind = lblEmpNamec.GetBPMBindingString(d1Table);
        lblLessCnts.XDataBind = lblLessCnts.GetBPMBindingString(d1Table);
        lblLackList.XDataBind = lblLackList.GetBPMBindingString(d1Table);
        lblReport_Type.XDataBind = lblReport_Type.GetBPMBindingString(d1Table);
        lblYearM.XDataBind = lblYearM.GetBPMBindingString(d1Table);
        lblCoAbbv.XDataBind = lblCoAbbv.GetBPMBindingString(d1Table);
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
    <script src="../../scripts/eForm/Base.min.js?20220624003"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>

    <script src="../../scripts/eForm/eform101.js?20240327002"></script>
    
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
                                <aspxform:XLabel ID="lblYm" runat="server"></aspxform:XLabel>
                                </div>

                            <div class="col-2 Title bg-gray" >
                                
                            </div>
                            <div class="col-4 ContentB">
                                <%--<aspxform:XExcelDataExportButton ID="XExcelDataExportButton1" ExportTableID="tableD1" PrintOut="true" runat=server  Text='匯出Excel'  Width="100px" DataMap="A->BPMFORMDBConnString:FRM101_D1.RemitDeptNo;B->BPMFORMDBConnString:FRM101_D1.RemitDept;C->BPMFORMDBConnString:FRM101_D1.RemitEmpNo;D->BPMFORMDBConnString:FRM101_D1.RemitEmpName;E->BPMFORMDBConnString:FRM101_D1.Amt"></aspxform:XExcelDataExportButton>--%>
<aspxform:XExcelDataExportButton ID="btnExport" ExportTableID="tableD1" PrintOut="true" runat=server  Text='匯出Excel'  Width="100px" DataMap="A->BPMFORMDBConnString:FRM101_D1.YearM;B->BPMFORMDBConnString:FRM101_D1.Deptno;C->BPMFORMDBConnString:FRM101_D1.DeptNamec;D->BPMFORMDBConnString:FRM101_D1.Empno;E->BPMFORMDBConnString:FRM101_D1.EmpNamec;F->BPMFORMDBConnString:FRM101_D1.LessCnts;G->BPMFORMDBConnString:FRM101_D1.LackList;H->BPMFORMDBConnString:FRM101_D1.Report_Type"></aspxform:XExcelDataExportButton>
                        
<%--<aspxform:XExcelDataExportButton ID="btnExport"
    runat="server"
    Text="匯出"
    ExportTableID="tableExport"
    DataMap="A->ym; B->deptno; C->deptabbv; D->empno; E->empnamec; F->less_cnts; G->lacklist; H->report_type" />--%>




                            </div>
                        </div>     
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm101_SalayrName", "備註")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctRemark" runat="server" />

                        <%--    <aspxform:XTextBox id="lblRemark" runat="server"></aspxform:XTextBox>--%>
                        </div>
                    </div>       

                    </br>

   <div >
    <table class="table table-bordered" id="tableD1" runat="server">
        <thead class="table-secondary">
            <tr>
                <th class="d-none" style="width: 100px;" id="thGno" runat="server" />
                <th class="tg-0pky table-warning" style="display: none"><%= PageLangs.Get("eform101_RemitDeptNo","公司別中文") %></th>
                <th class="tg-0pky table-warning" style="display: none"><%= PageLangs.Get("eform101_RemitDeptNo","年月") %></th>

                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform101_RemitDeptNo","部門編號") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform101_RemitDept","部門名稱") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform101_RemitEmpNo","員工工號") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform101_RemitEmpName","員工姓名") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform101_RemitEmpName","缺繳篇數") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform101_RemitEmpName","缺繳日期") %></th>
                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform101_Amt","日/週報") %></th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td class="Tb-middle TBborder" style="display: none">
                    <div>
                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                    </div>
                </td>
                <td class="Tb-middle TBborder" style="display: none">
                    <aspxform:XTextBox ID="lblCoAbbv" runat="server" HiddenInput="true"></aspxform:XTextBox>
                    </td>
                <td class="Tb-middle TBborder" style="display: none">
                    <aspxform:XTextBox ID="lblYearM" runat="server" HiddenInput="true"></aspxform:XTextBox>
                    </td>

                <td class="TBborder col-1 align-middle">
                                   
                            
                        <aspxform:XLabel ID="lblDeptno" runat="server"></aspxform:XLabel>
                                  
                </td>
                <td class="TBborder col-1 align-middle">
                                   
                        <aspxform:XLabel ID="lblDeptNamec" runat="server"></aspxform:XLabel>
                                   
                </td>
                <td class="TBborder col-1 align-middle">
                                   
                    <aspxform:XLabel ID="lblEmpno" name="ProductPrice" runat="server"></aspxform:XLabel>
                                   
                </td>
                    <td class="TBborder col-1 align-middle">
                                    
                            <aspxform:XLabel ID="lblEmpNamec" name="ProductPrice" runat="server"></aspxform:XLabel>
                    </td>
                    <td class="TBborder col-1 align-middle">
                                    
                            <aspxform:XLabel ID="lblLessCnts" name="ProductPrice" runat="server"></aspxform:XLabel>
                    </td>
                <td class="TBborder col-6 align-middle">
                                    
                            <aspxform:XLabel ID="lblLackList" name="ProductPrice" runat="server"></aspxform:XLabel>
                    </td>
                <td class="TBborder col-1 align-middle">
                                    
                            <aspxform:XLabel ID="lblReport_Type" name="ProductPrice" runat="server"></aspxform:XLabel>
                    
                    </td>
            </tr>
                        </tbody>

    </table>


</div>

                    <div >
                        </div>
                                      
                    
                    <div class="mt-4">
                        <!-- 各表單內容 -->
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" IsShowUploader="true" ReadOnly="true" />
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
            };
        });
    </script>
</body>
</html>
