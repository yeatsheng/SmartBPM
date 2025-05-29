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
        var formData = GetFormData<Form135Data>();
        hidFolio.Value = formData.APP_EFORM_COMMON.Folio;

        var masterTable = "FRM135";
        var d1Table = "FRM135_D1";
        var srv = new FRM135Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_135", "月請假時數彙總表");
        Title = formName;
        uceFormHeader.FormName = formName;
        var bpStation = GetBPstation();
        hfBpStation.Value = bpStation;
        hidCoCodeName.Value = formData.FRM135.CoCodeName;
        hidCalYM.Value = formData.FRM135.CalYM;


        //顯示[匯出excel]
        //btnExport.Visible = true;

        //btnExport.ToolTip = hidFolio.Value;//匯出的檔案名稱同主旨
        //btnExport.Click += btnExport_Click;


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


        txtCalYM.XDataBind = txtCalYM.GetBPMBindingString(masterTable);
        txtATYM.XDataBind = txtATYM.GetBPMBindingString(masterTable);
        txtSDATE.XDataBind = txtSDATE.GetBPMBindingString(masterTable);
        txtEDATE.XDataBind = txtEDATE.GetBPMBindingString(masterTable);

        uctRemark.XDataBind = uctRemark.GetBPMBindingString(masterTable);
        //hidCoCodeName.XDataBind = hidCoCodeName.GetBPMBindingString(masterTable);
        //txtCoCodeName.XDataBind = txtCoCodeName.GetBPMBindingString(masterTable);

        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);
        lbldeptabbv.XDataBind = lbldeptabbv.GetBPMBindingString(d1Table);
        lblempno.XDataBind = lblempno.GetBPMBindingString(d1Table);
        lblempnamec.XDataBind = lblempnamec.GetBPMBindingString(d1Table);
        lblABS01.XDataBind = lblABS01.GetBPMBindingString(d1Table);
        lblABS02.XDataBind = lblABS02.GetBPMBindingString(d1Table);
        lblABS18.XDataBind = lblABS18.GetBPMBindingString(d1Table);
        lblABS040.XDataBind = lblABS040.GetBPMBindingString(d1Table);
        lblABS028.XDataBind = lblABS028.GetBPMBindingString(d1Table);
        lblABS048.XDataBind = lblABS048.GetBPMBindingString(d1Table);
        lblMaternityWithoutSalary.XDataBind = lblMaternityWithoutSalary.GetBPMBindingString(d1Table);
        lblABS07.XDataBind = lblABS07.GetBPMBindingString(d1Table);
        lblABS057.XDataBind = lblABS057.GetBPMBindingString(d1Table);
        lblABS058.XDataBind = lblABS058.GetBPMBindingString(d1Table);
        lblABS059.XDataBind = lblABS059.GetBPMBindingString(d1Table);
        lblABS061.XDataBind = lblABS061.GetBPMBindingString(d1Table);
        lblABS098.XDataBind = lblABS098.GetBPMBindingString(d1Table);

        lblABS03.XDataBind = lblABS03.GetBPMBindingString(d1Table);
        lblABS04.XDataBind = lblABS04.GetBPMBindingString(d1Table);
        lblABS19.XDataBind = lblABS19.GetBPMBindingString(d1Table);
        lblABS041.XDataBind = lblABS041.GetBPMBindingString(d1Table);

        lblABS08.XDataBind = lblABS08.GetBPMBindingString(d1Table);
        lblABS024.XDataBind = lblABS024.GetBPMBindingString(d1Table);
        lblABS11.XDataBind = lblABS11.GetBPMBindingString(d1Table);
        lblABS09.XDataBind = lblABS09.GetBPMBindingString(d1Table);
        lblABS10.XDataBind = lblABS10.GetBPMBindingString(d1Table);
        lblABS033.XDataBind = lblABS033.GetBPMBindingString(d1Table);
        lblABS029.XDataBind = lblABS029.GetBPMBindingString(d1Table);
        lblABS12.XDataBind = lblABS12.GetBPMBindingString(d1Table);
        lblABS032.XDataBind = lblABS032.GetBPMBindingString(d1Table);
        lblABS026.XDataBind = lblABS026.GetBPMBindingString(d1Table);
        lblABS049.XDataBind = lblABS049.GetBPMBindingString(d1Table);

        lblABS05.XDataBind = lblABS05.GetBPMBindingString(d1Table);
        lblABS06.XDataBind = lblABS06.GetBPMBindingString(d1Table);
        lblABS14.XDataBind = lblABS14.GetBPMBindingString(d1Table);
        lblABS15.XDataBind = lblABS15.GetBPMBindingString(d1Table);
        lblABS16.XDataBind = lblABS16.GetBPMBindingString(d1Table);
        lblABS050.XDataBind = lblABS050.GetBPMBindingString(d1Table);
        lblABS051.XDataBind = lblABS051.GetBPMBindingString(d1Table);
        lblABS044.XDataBind = lblABS044.GetBPMBindingString(d1Table);
        lblABS045.XDataBind = lblABS045.GetBPMBindingString(d1Table);
        lblABS046.XDataBind = lblABS046.GetBPMBindingString(d1Table);
        lblABS047.XDataBind = lblABS047.GetBPMBindingString(d1Table);
        lblABS036.XDataBind = lblABS036.GetBPMBindingString(d1Table);

        lblNEW_PAY_HRS.XDataBind = lblNEW_PAY_HRS.GetBPMBindingString(d1Table);
        lblOTTYPE4_ABS014.XDataBind = lblOTTYPE4_ABS014.GetBPMBindingString(d1Table);
        lblOTTYPE4_ABS015.XDataBind = lblOTTYPE4_ABS015.GetBPMBindingString(d1Table);
        lblOTTYPE4_ABS016.XDataBind = lblOTTYPE4_ABS016.GetBPMBindingString(d1Table);
        lblOTTYPE4_ABS052.XDataBind = lblOTTYPE4_ABS052.GetBPMBindingString(d1Table);
        lblOTTYPE4_ABS053.XDataBind = lblOTTYPE4_ABS053.GetBPMBindingString(d1Table);
        lblOTTYPE4_ABS044.XDataBind = lblOTTYPE4_ABS044.GetBPMBindingString(d1Table);
        lblOTTYPE4_ABS045.XDataBind = lblOTTYPE4_ABS045.GetBPMBindingString(d1Table);
        lblOTTYPE4_ABS046.XDataBind = lblOTTYPE4_ABS046.GetBPMBindingString(d1Table);
        lblOTTYPE4_ABS047.XDataBind = lblOTTYPE4_ABS047.GetBPMBindingString(d1Table);

        //畫面隱藏
        txtdeptno.XDataBind = txtdeptno.GetBPMBindingString(d1Table);
        txtDUTYNO.XDataBind = txtDUTYNO.GetBPMBindingString(d1Table);
        txtDCLASS.XDataBind = txtDCLASS.GetBPMBindingString(d1Table);
        txtDLEVEL.XDataBind = txtDLEVEL.GetBPMBindingString(d1Table);
        txtSIGNCODE.XDataBind = txtSIGNCODE.GetBPMBindingString(d1Table);
        txtFULLABS.XDataBind = txtFULLABS.GetBPMBindingString(d1Table);
        txtGENDER.XDataBind = txtGENDER.GetBPMBindingString(d1Table);
        txtEDUCODE.XDataBind = txtEDUCODE.GetBPMBindingString(d1Table);
        txtWORKYEARS.XDataBind = txtWORKYEARS.GetBPMBindingString(d1Table);
        txtLOCATION.XDataBind = txtLOCATION.GetBPMBindingString(d1Table);
        txtIO.XDataBind = txtIO.GetBPMBindingString(d1Table);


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
    <script src="../../scripts/eForm/Base.min.js?20220624005"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>


    <script src="../../scripts/eForm/eform135.js?202505280002"></script>
<%--    <script src="https://unpkg.com/exceljs/dist/exceljs.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/FileSaver.js/2.0.5/FileSaver.min.js"></script>--%>


    <!-- 保留 exceljs + FileSaver -->
<%--<script src="https://unpkg.com/exceljs/dist/exceljs.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/FileSaver.js/2.0.5/FileSaver.min.js"></script>--%>

<%--<script src="/Scripts/exceljs.min.js"></script>
<script src="/Scripts/FileSaver.min.js"></script>--%>

    <script src="../../scripts/eForm/eform135/exceljs.min.js"></script>
        <script src="../../scripts/eForm/eform135/FileSaver.min.js"></script>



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
                                <%=PageLangs.Get("EForm135_ym", "計薪年月")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <aspxform:XTextBox ID="txtCalYM" runat="server" BorderColor="#DCDCDC" Enabled="false"></aspxform:XTextBox>
                                </div>

                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm135_ATYM", "考勤月度")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <aspxform:XTextBox ID="txtATYM" runat="server" BorderColor="#DCDCDC" ></aspxform:XTextBox>
                                                                      <!-- 換成一般的 button，就不會有奇怪的內建匯出了 -->
<button id="btnExport" type="button" class="btn btn-primary">匯出Excel</button>
                                </div>
                        </div>  
                    
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm135_DATERan", "考勤區間")%>
                            </div>
                            <div class="col-10 ContentA AlignL"> 
                                <aspxform:XTextBox ID="txtSEdate" runat="server" BorderColor="#DCDCDC" ></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtSDATE" runat="server" BorderColor="#DCDCDC" style="display:none"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtEDATE" runat="server" BorderColor="#DCDCDC" style="display:none"></aspxform:XTextBox>


                                </div>
                        </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm135_Remark", "備註")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctRemark" runat="server" />
                            <%--<aspxform:XTextBox ID="hidCoCodeName" runat="server" HiddenInput="true"></aspxform:XTextBox>--%>
                        </div>
                    </div>       

                    </br>

   <div >
    <ul class="nav nav-tabs mt-4">

  <li class="nav-item"><a class="nav-link active" href="#" data-target="col-basic">無薪假</a></li>
  <li class="nav-item"><a class="nav-link" href="#" data-target="col-leave">半薪假</a></li>
  
<li class="nav-item"><a class="nav-link" href="#" data-target="col-grid3">全薪假</a></li>
<li class="nav-item"><a class="nav-link" href="#" data-target="col-grid4">出勤加班</a></li>
<li class="nav-item"><a class="nav-link" href="#" data-target="col-grid5">特休補休結薪</a></li>
</ul>

                    <table id="tableD1" runat="server" class="table table-bordered mt-4">
                        <thead class="table-secondary">
                            <tr>
                                <%-- <th class="d-none" style="width: 100px;" id="thGno" runat="server"/>--%>
     <th class="tg-0pky table-warning col-fixed" style="display: none"><%= PageLangs.Get("eform135_Dele","刪除欄位") %></th>           
<th class="tg-0pky table-warning col-fixed" ><%= PageLangs.Get("eform135_DeptNo","部門名稱") %></th>
<th class="tg-0pky table-warning col-fixed" ><%= PageLangs.Get("eform135_Dept","工號") %></th>
<th class="tg-0pky table-warning col-fixed" ><%= PageLangs.Get("eform135_EmpNo","姓名") %></th>

<th class="tg-0pky table-warning col-basic" ><%= PageLangs.Get("eform135_ABS01","事假") %></th>
<th class="tg-0pky table-warning col-basic" ><%= PageLangs.Get("eform135_ABS02","家庭照顧假") %></th>
<th class="tg-0pky table-warning col-basic" ><%= PageLangs.Get("eform135_ABS18","無薪病假") %></th>
<th class="tg-0pky table-warning col-basic" ><%= PageLangs.Get("eform135_ABS040","無薪生理假") %></th>
<th class="tg-0pky table-warning col-basic"><%= PageLangs.Get("eform135_ABS028","無薪安胎假") %></th>
<th class="tg-0pky table-warning col-basic"><%= PageLangs.Get("eform135_ABS048","無薪颱風假") %></th>
<th class="tg-0pky table-warning col-basic"><%= PageLangs.Get("eform135_MaternityWithoutSalary","無薪產假(流產)") %></th>
<th class="tg-0pky table-warning col-basic"><%= PageLangs.Get("eform135_ABS07","曠職") %></th>
<th class="tg-0pky table-warning col-basic"><%= PageLangs.Get("eform135_ABS057","防疫照顧假") %></th>
<th class="tg-0pky table-warning col-basic"><%= PageLangs.Get("eform135_ABS058","自主健康管理") %></th>
<th class="tg-0pky table-warning col-basic"><%= PageLangs.Get("eform135_ABS059","防疫隔離假") %></th>
<th class="tg-0pky table-warning col-basic"><%= PageLangs.Get("eform135_ABS061","疫苗接種假") %></th>
<th class="tg-0pky table-warning col-basic"><%= PageLangs.Get("eform135_ABS098","特別請假(無薪)") %></th>

        <th class="tg-0pky table-warning col-leave"><%= PageLangs.Get("eform135_ABS03","一般病假") %></th>
        <th class="tg-0pky table-warning col-leave"><%= PageLangs.Get("eform135_ABS04","生理假") %></th>
        <th class="tg-0pky table-warning col-leave"><%= PageLangs.Get("eform135_ABS19","半薪產假") %></th>          
        <th class="tg-0pky table-warning col-leave"><%= PageLangs.Get("eform135_ABS041","半薪產假(流產)") %></th>
                           
<th class="tg-0pky table-warning col-grid3"><%= PageLangs.Get("eform135_ABS08","特休") %></th>
<th class="tg-0pky table-warning col-grid3"><%= PageLangs.Get("eform135_ABS024","加班補休") %></th>
<th class="tg-0pky table-warning col-grid3"><%= PageLangs.Get("eform135_ABS11","喪假") %></th>
<th class="tg-0pky table-warning col-grid3"><%= PageLangs.Get("eform135_ABS09","婚假") %></th>
<th class="tg-0pky table-warning col-grid3"><%= PageLangs.Get("eform135_ABS10","一般產假") %></th>
<th class="tg-0pky table-warning col-grid3"><%= PageLangs.Get("eform135_ABS033","產假(流產)") %></th>
<th class="tg-0pky table-warning col-grid3"><%= PageLangs.Get("eform135_ABS029","陪產假") %></th>
<th class="tg-0pky table-warning col-grid3"><%= PageLangs.Get("eform135_ABS12","公假") %></th>
<th class="tg-0pky table-warning col-grid3"><%= PageLangs.Get("eform135_ABS032","公傷病假") %></th>
<th class="tg-0pky table-warning col-grid3"><%= PageLangs.Get("eform135_ABS026","謀職假") %></th>
<th class="tg-0pky table-warning col-grid3"><%= PageLangs.Get("eform135_ABS049","產檢假") %></th>
                     

                            <th class="tg-0pky table-warning col-grid4"><%= PageLangs.Get("eform135_ABS05","忘刷卡(次)") %></th>
                            <th class="tg-0pky table-warning col-grid4"><%= PageLangs.Get("eform135_ABS06","遲到早退(次)") %></th>
                            <th class="tg-0pky table-warning col-grid4"><%= PageLangs.Get("eform135_ABS14","加班(1.34)") %></th>
                            <th class="tg-0pky table-warning col-grid4"><%= PageLangs.Get("eform135_ABS15","加班(1.67)") %></th>
                            <th class="tg-0pky table-warning col-grid4"><%= PageLangs.Get("eform135_ABS16","國定假日加班(1+1)") %></th>
                            <th class="tg-0pky table-warning col-grid4"><%= PageLangs.Get("eform135_ABS050","國定假日加班(1+1.34)") %></th>
                            <th class="tg-0pky table-warning col-grid4"><%= PageLangs.Get("eform135_ABS051","國定假日加班(1+1.67)") %></th>
                            <th class="tg-0pky table-warning col-grid4"><%= PageLangs.Get("eform135_ABS044","休息日加班(1.34)") %></th>
                            <th class="tg-0pky table-warning col-grid4"><%= PageLangs.Get("eform135_ABS045","休息日加班(1.67)") %></th>
                            <th class="tg-0pky table-warning col-grid4"><%= PageLangs.Get("eform135_ABS046","休息日加班(2.67)") %></th>
                            <th class="tg-0pky table-warning col-grid4"><%= PageLangs.Get("eform135_ABS047","特殊加班(1+2)") %></th>
                            <th class="tg-0pky table-warning col-grid4"><%= PageLangs.Get("eform135_ABS036","加班(申請補休)") %></th>

<th class="tg-0pky table-warning col-grid5"><%= PageLangs.Get("eform135_NEW_PAY_HRS","特休") %></th>
<th class="tg-0pky table-warning col-grid5"><%= PageLangs.Get("eform135_OTTYPE4_ABS014","補休結薪(1.34)") %></th>
<th class="tg-0pky table-warning col-grid5"><%= PageLangs.Get("eform135_OTTYPE4_ABS015","補休結薪(1.67)") %></th>
<th class="tg-0pky table-warning col-grid5"><%= PageLangs.Get("eform135_OTTYPE4_ABS016","補休結薪國定(1+1)") %></th>
<th class="tg-0pky table-warning col-grid5"><%= PageLangs.Get("eform135_OTTYPE4_ABS052","補休結薪國定(1.34)") %></th>
<th class="tg-0pky table-warning col-grid5"><%= PageLangs.Get("eform135_OTTYPE4_ABS053","補休結薪國定(1.67)") %></th>
<th class="tg-0pky table-warning col-grid5"><%= PageLangs.Get("eform135_OTTYPE4_ABS044","補休結薪休息日(1.34)") %></th>
<th class="tg-0pky table-warning col-grid5"><%= PageLangs.Get("eform135_OTTYPE4_ABS045","補休結薪休息日(1.67)") %></th>
<th class="tg-0pky table-warning col-grid5"><%= PageLangs.Get("eform135_OTTYPE4_ABS046","補休結薪休息日(2.67)") %></th>
<th class="tg-0pky table-warning col-grid5"><%= PageLangs.Get("eform135_OTTYPE4_ABS047","補休結薪特殊(1+2)") %></th>

                                
                            </tr>

                        </thead>
                        <tbody >
                            <tr >
                                <%--<td class="Tb-middle TBborder" style="display: none">
                                    <div>
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                    </div>
                                </td>--%>

<td style="display: none">
    <aspxform:XTextBox ID="txtdeptno" runat="server" style="display: none"></aspxform:XTextBox>
    <aspxform:XTextBox ID="txtDUTYNO" runat="server" style="display: none"></aspxform:XTextBox>
    <aspxform:XTextBox ID="txtDCLASS" runat="server" style="display: none"></aspxform:XTextBox>
    <aspxform:XTextBox ID="txtDLEVEL" runat="server" style="display: none"></aspxform:XTextBox>
    <aspxform:XTextBox ID="txtSIGNCODE" runat="server" style="display: none"></aspxform:XTextBox>
    <aspxform:XTextBox ID="txtFULLABS" runat="server" style="display: none"></aspxform:XTextBox>
    <aspxform:XTextBox ID="txtGENDER" runat="server" style="display: none"></aspxform:XTextBox>

    <aspxform:XTextBox ID="txtEDUCODE" runat="server" style="display: none"></aspxform:XTextBox>
    <aspxform:XTextBox ID="txtWORKYEARS" runat="server" style="display: none"></aspxform:XTextBox>
    <aspxform:XTextBox ID="txtLOCATION" runat="server" style="display: none"></aspxform:XTextBox>
    <aspxform:XTextBox ID="txtIO" runat="server" style="display: none"></aspxform:XTextBox>

</td>

                                <td class="TBborder col-1 align-middle col-fixed">
                                    <aspxform:XLabel ID="lbldeptabbv" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-fixed">
                                    <aspxform:XLabel ID="lblempno" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-fixed">
                                    <aspxform:XLabel ID="lblempnamec" runat="server" />
                                </td>
                                 <td class="TBborder col-1 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS01" name="ProductPrice" runat="server"></aspxform:XLabel>
                                 </td>
                                <td class="TBborder col-1 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS02" name="ProductPrice" runat="server"></aspxform:XLabel>
                                 </td>
                                <td class="TBborder col-1 align-middle col-basic">
                                     <aspxform:XLabel ID="lblABS18" name="ProductPrice" runat="server"></aspxform:XLabel>
                                 </td>
                                <td class="TBborder col-1 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS040" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS028" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS048" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-basic">
                                    <aspxform:XLabel ID="lblMaternityWithoutSalary" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS07" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS057" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS058" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS059" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS061" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS098" runat="server" />
                                </td>


<td class="TBborder col-1 align-middle col-leave">
    <aspxform:XLabel ID="lblABS03" runat="server" />
</td>
<td class="TBborder col-1 align-middle col-leave">
    <aspxform:XLabel ID="lblABS04" runat="server" />
</td>
<td class="TBborder col-1 align-middle col-leave">
    <aspxform:XLabel ID="lblABS19" runat="server" />
</td>
<td class="TBborder col-1 align-middle col-leave">
    <aspxform:XLabel ID="lblABS041" runat="server" />
</td>

                    <td class="TBborder col-1 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS08" runat="server" />
                    </td>
                    <td class="TBborder col-1 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS024" runat="server" />
                    </td>
                    <td class="TBborder col-1 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS11" runat="server" />
                    </td>
                    <td class="TBborder col-1 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS09" runat="server" />
                    </td>
                    <td class="TBborder col-1 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS10" runat="server" />
                    </td>
                    <td class="TBborder col-1 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS033" runat="server" />
                    </td>
                    <td class="TBborder col-1 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS029" runat="server" />
                    </td>
                    <td class="TBborder col-1 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS12" runat="server" />
                    </td>
                    <td class="TBborder col-1 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS032" runat="server" />
                    </td>
                    <td class="TBborder col-1 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS026" runat="server" />
                    </td>
                    <td class="TBborder col-1 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS049" runat="server" />
                    </td>

                                <td class="TBborder col-1 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS05" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS06" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS14" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS15" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS16" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS050" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS051" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS044" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS045" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS046" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS047" runat="server" />
                                </td>
                                <td class="TBborder col-1 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS036" runat="server" />
                                </td>

<td class="TBborder col-1 align-middle col-grid5">
    <aspxform:XLabel ID="lblNEW_PAY_HRS" runat="server" />
</td>
<td class="TBborder col-1 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS014" runat="server" />
</td>
<td class="TBborder col-1 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS015" runat="server" />
</td>
<td class="TBborder col-1 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS016" runat="server" />
</td>
<td class="TBborder col-1 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS052" runat="server" />
</td>
<td class="TBborder col-1 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS053" runat="server" />
</td>
<td class="TBborder col-1 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS044" runat="server" />
</td>
<td class="TBborder col-1 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS045" runat="server" />
</td>
<td class="TBborder col-1 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS046" runat="server" />
</td>
<td class="TBborder col-1 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS047" runat="server" />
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
                <input type="hidden" id="hidCoCodeName" runat="server" />
  <input type="hidden" id="hidCalYM" runat="server" />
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
            applyRed();
            fillDateInfoByCalYM(); // 填入欄位值

        });
		TOPCO.FnAfterPost = function (data) {
			//送件提交後事件  
            //return FinishHandle(TOPCO.tempData);

            if (agent.StepName.split('-')[0] === 'FINISH') { //FINISH
                //sendHR(data);
                return FinishHandle(TOPCO.tempData);
            }
        };
		TOPCO.FnAfterRecedeApply = function (data) {
			//退件給申請人事件  
		};	
		TOPCO.FnAfterRecedeOther = function (data) {
			//退件給非申請人事件
        };
            debugger;


            //document.getElementById('btnExport').addEventListener('click', function (e) {
            //    e.preventDefault();

            //    // 1. 抓到 tableD1
            //    var tbl = document.getElementById('tableD1');
            //    var coName = document.getElementById('hidCoCodeName').value;
            //    var calYM = document.getElementById('hidCalYM').value;

            //    // 2. 轉成 workbook
            //    var sheetName = (coName + '-' + calYM)
            //        .substring(0, 31)
            //        .replace(/[\]\\\/\?\*\[\]]/g, '');
            //    //var wb = XLSX.utils.table_to_book(tbl, { sheet: sheetName });
            //    var wb = XLSX.utils.table_to_book(tbl, {
            //        sheet: sheetName,
            //        raw: true
            //    });


            //    // 3. 找到剛剛產出的 worksheet
            //    var ws = wb.Sheets[sheetName];
            //    var range = XLSX.utils.decode_range(ws['!ref']);

                

            //    // 4. 動態偵測標題列「工號」在哪一欄
            //    var gonghaoCol = -1;
            //    for (var C = range.s.c; C <= range.e.c; ++C) {
            //        var hdr = ws[XLSX.utils.encode_cell({ c: C, r: range.s.r })];
            //        if (hdr && hdr.v && hdr.v.toString().trim() === '工號') {
            //            gonghaoCol = C;
            //            break;
            //        }
            //    }

            //    // 5. 如果找到，就把從第2列開始整欄都設成文字型別
            //    if (gonghaoCol >= 0) {
            //        // （也可以設定整欄格式讓 Excel 顯示為文字）
            //        ws['!cols'] = ws['!cols'] || [];
            //        ws['!cols'][gonghaoCol] = { z: '@' };

            //        // 再把每個儲存格的 type 也設成 string
            //        for (var R = range.s.r + 1; R <= range.e.r; ++R) {
            //            var addr = XLSX.utils.encode_cell({ c: gonghaoCol, r: R });
            //            var cell = ws[addr];
            //            if (cell != null) {
            //                cell.t = 's';
            //                cell.v = cell.v.toString();
            //            }
            //        }
            //    }

            //    //// 建一個 cols 陣列，如果之前沒有就 new 一個
            //    //ws['!cols'] = ws['!cols'] || [];
            //    //// 把 B 欄(索引1) 寬度設為 15 個字元寬 (wch = character width)
            //    //ws['!cols'][1] = { wch: 15 };


            //    // 一次設定整個 cols 陣列
            //    ws['!cols'] = [];
            //    for (var C = 0; C <= 47; C++) {
            //        ws['!cols'][C] = { wch: 12 }; // 全欄預設12字元寬
            //    }
            //    // 然後特別把工號那一欄加寬
            //    ws['!cols'][1].wch = 15;


            //    // 6. 寫檔下載
            //    var fileName = ("月請假時數彙總表-" + calYM)
            //        .substring(0, 31)
            //        .replace(/[\]\\\/\?\*\[\]]/g, '');
            //    //XLSX.writeFile(wb, fileName + '.xlsx');


            //    const ExcelJS = require('exceljs');

            //    const workbook = new ExcelJS.Workbook();
            //    const sheet = workbook.addWorksheet('Sheet1');

            //    sheet.getCell('A1').value = 'Hello';
            //    sheet.getCell('A1').font = {
            //        color: { argb: 'FFFF0000' }, // 紅色
            //        bold: true,
            //    };

            //    workbook.xlsx.writeFile('styled.xlsx');

            //});



            applyRed();
        </script>
        <script>
            document.getElementById('btnExport').addEventListener('click', async function () {
                debugger;
                // 如果 ExcelJS 尚未載入，先載入必要 script
                if (typeof ExcelJS === 'undefined') {
                    await loadScript('https://unpkg.com/exceljs/dist/exceljs.min.js');
                }

                if (typeof saveAs === 'undefined') {
                    await loadScript('https://cdnjs.cloudflare.com/ajax/libs/FileSaver.js/2.0.5/FileSaver.min.js');
                }



                const tbl = document.getElementById('tableD1');

                //var coName = document.getElementById('hidCoCodeName').value;
                //var calYM = document.getElementById('hidCalYM').value;

                const workbook = new ExcelJS.Workbook();

                const coName = document.getElementById('hidCoCodeName').value;
                const calYM = document.getElementById('hidCalYM').value;
                let sheetName = (coName + '-' + calYM)
                    .substring(0, 31)                     // 限制長度
                    .replace(/[\]\\\/\?\*\[\]]/g, '');    // 過濾非法字元
                const sheet = workbook.addWorksheet(sheetName);

                // ⛔ 先刪除 HTML 表格的 A 欄（每列的第 0 欄）：
                for (let row of tbl.rows) {
                    row.deleteCell(0);
                }

                // 合併 A1 到 H1，寫上 coName（公司名稱）
                sheet.mergeCells('A1:H1');
                sheet.getCell('A1').value = coName;
                sheet.getCell('A1').font = { bold: true, size: 12 };
                sheet.getCell('A1').alignment = { horizontal: 'left' };

                // 合併 A2 到 H2，寫上 計算年月
                sheet.mergeCells('A2:H2');
                sheet.getCell('A2').value = '計算年月：' + calYM;
                sheet.getCell('A2').font = { italic: true, size: 11 };
                sheet.getCell('A2').alignment = { horizontal: 'left' };

                const trs = tbl.querySelectorAll('tr');
                trs.forEach((tr, rowIdx) => {
                    const cells = Array.from(tr.querySelectorAll('th, td'));

                    // 將第12到16欄（L~P）取出移到最後
                    const fixedPart = cells.slice(0, 11);             // 前11欄
                    const movedPart = cells.slice(11, 16);            // L~P欄
                    const remainingPart = cells.slice(16);            // 後面其他欄
                    const reorderedCells = fixedPart.concat(remainingPart, movedPart); // 新順序

                    reorderedCells.forEach((cell, colIdx) => {
                        const value = cell.innerText.trim();
                        const excelCell = sheet.getCell(rowIdx + 3, colIdx + 1); // +3 是從第3列開始
                        excelCell.value = value;

                        if (rowIdx === 0) {
                            excelCell.font = { bold: true };
                        }
                    });
                });


                //// 將 table 的內容加進 Excel
                //const trs = tbl.querySelectorAll('tr');
                //trs.forEach((tr, rowIdx) => {
                //    const cells = tr.querySelectorAll('th, td');
                //    cells.forEach((cell, colIdx) => {
                //        const value = cell.innerText.trim();
                //        const excelCell = sheet.getCell(rowIdx + 3, colIdx + 1); // +3 是從第3列開始
                //        excelCell.value = value;

                //        if (rowIdx === 0) {
                //            excelCell.font = { bold: true };
                //        }
                //    });
                //});



                // 設定欄寬（全部 12，B欄加寬 15）
                //for (let i = 1; i <= 48; i++) {
                //    sheet.getColumn(i).width = (i === 2) ? 15 : 12;
                //}

                for (let i = 1; i <= 48; i++) {
                    if (i === 1) {
                        sheet.getColumn(i).width = 12; // A欄
                    } else if (i === 2) {
                        sheet.getColumn(i).width = 12; // B欄
                    } else {
                        sheet.getColumn(i).width = 12; // 其他欄
                    }
                }

                //大於等於16小時：事假(ABS01)D、無薪病假(ABS18)F、無薪颱風假(ABS048)I、一般病假(ABS03)Q
                //大於0小時：事假(ABS01)D、半薪產假(ABS19)N、產假(ABS10)T、產假(ABS033)U、婚假(ABS09)S、喪假(ABS11)R
                //ABS08 (特休)P >= 24小時時，標示為紅色(特休欄位有兩個注意代號)
                //>= 3小時時，標示為紅色ABS05 (忘刷卡)AA、ABS06 (遲到早退)AB

                //// 把 A1 設成紅色粗體
                //sheet.getCell('A1').font = {
                //    color: { argb: 'FFFF0000' },
                //    bold: true
                //};

                // 1. 定義一組條件規則：欄位索引（1-based）、門檻值、比較方式
                const rules = [
                    { cols: [6, 9, 17], test: v => v > 16 },   // F,I,Q > 16
                    { cols: [4, 14, 18, 19, 20, 21], test: v => v > 0 }, // D,N,T,U,S,R >0
                    { cols: [16], test: v => v >= 24 },  // P >= 24
                    { cols: [27, 28], test: v => v >= 3 }   // AA, AB >= 3
                ];

                // 2. 一次跑完整個表格
                for (let row = 2; row <= sheet.rowCount; row++) {
                    rules.forEach(rule => {
                        rule.cols.forEach(col => {
                            const cell = sheet.getCell(row, col);
                            const v = parseFloat(cell.value);
                            if (!isNaN(v) && rule.test(v)) {
                                cell.font = { color: { argb: 'FFFF0000' } };
                            }
                        });
                    });
                }


                //// 調整 D 欄（第4欄）從第2列開始，如果數值 > 1，就讓文字變紅
                //for (let row = 2; row <= sheet.rowCount; row++) {
                //    const cell = sheet.getCell(row, 4); // 第4欄是D欄

                //    const val = parseFloat(cell.value);
                //    if (!isNaN(val) && val > 1) {
                //        cell.font = {
                //            color: { argb: 'FFFF0000' } // 紅色字
                //        };
                //    }
                //}
                //// 調整 F、I、Q 欄，從第2列開始，如果數值 > 16，就讓文字變紅
                //const highlightCols = [6, 9, 17]; // F, I, Q 欄的索引（1-based）
                //for (let row = 2; row <= sheet.rowCount; row++) {
                //    highlightCols.forEach(col => {
                //        const cell = sheet.getCell(row, col);
                //        const val = parseFloat(cell.value);
                //        if (!isNaN(val) && val > 16) {
                //            cell.font = {
                //                color: { argb: 'FFFF0000' } // 紅色字
                //            };
                //        }
                //    });
                //}



                // 匯出下載
                const buffer = await workbook.xlsx.writeBuffer();
                const fileName = "月請假時數彙總表-" + calYM + ".xlsx";
                saveAs(new Blob([buffer]), fileName);


                /*saveAs(new Blob([buffer]), '月請假時數.xlsx');*/
            });
        </script>



    </form>

    <script type="text/javascript">
        $(document).ready(function () {
            $("#txtSEdate").css("width", "191px");
            //必填欄位
            validateMsg = {

                txtYMValue: '<%= PageLangs.Get("eform135_YMValue","計薪年月必填") %>',
            };
        });
    </script>
</body>
</html>
