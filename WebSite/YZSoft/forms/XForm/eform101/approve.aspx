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
        else
        {
            div1.Visible = false;
            XExcelDataExportButton1.Visible = false;
            //XExcelDataExportButton1.ToolTip = "檔案下載";
        }

        lblYm.XDataBind = lblYm.GetBPMBindingString(masterTable);
        lblRemark.XDataBind = lblRemark.GetBPMBindingString(masterTable);


        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);
        lblDeptno.XDataBind = lblDeptno.GetBPMBindingString(d1Table);
        lblDeptNamec.XDataBind = lblDeptNamec.GetBPMBindingString(d1Table);
        lblEmpno.XDataBind = lblEmpno.GetBPMBindingString(d1Table);
        lblEmpNamec.XDataBind = lblEmpNamec.GetBPMBindingString(d1Table);
        lblLessCnts.XDataBind = lblLessCnts.GetBPMBindingString(d1Table);
        lblLackList.XDataBind = lblLackList.GetBPMBindingString(d1Table);
        lblReport_Type.XDataBind = lblReport_Type.GetBPMBindingString(d1Table);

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
<%--    <script src="../../scripts/eForm/eform101.js?20240327002"></script>--%>
    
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

                            <div class="col-2 Title bg-gray">
                                
                            </div>
                            <div class="col-4 ContentA AlignL">
                            
                        </div>
                        </div>     
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm101_SalayrName", "備註")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox id="lblRemark" runat="server"></aspxform:XTextBox>
                        </div>
                    </div>       

                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                           
                            </div>
                        <div class="col-4 ContentB">
                              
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
                <th class="d-none" style="width: 100px;" id="thGno" runat="server" />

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
                <td class="tg-0pky"><uc3:ucHtmlText ID="lblDeptno" runat="server" /></td>
                <td class="tg-0pky"><uc3:ucHtmlText ID="lblDeptNamec" runat="server" /></td>
                <td class="tg-0pky"><uc3:ucHtmlText ID="lblEmpno" runat="server" /></td>
                <td class="tg-0pky"><uc3:ucHtmlText ID="lblEmpNamec" runat="server" /></td>
            
                 <td class="TBborder col-2 align-middle">
                        <aspxform:XLabel ID="lblLessCnts" runat="server"></aspxform:XLabel>
                  </td>
                <td class="tg-0pky"><uc3:ucHtmlText ID="lblLackList" runat="server" /></td>
                <td class="tg-0pky"><uc3:ucHtmlText ID="lblReport_Type" runat="server" /></td>

            </tr>
            
        </tbody>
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
            };
        });
    </script>
</body>
</html>
