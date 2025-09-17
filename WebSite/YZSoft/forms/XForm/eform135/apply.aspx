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
        hidCoCodeName.Text=CoAbbv;

        var loginUserID = LoginUser.UserID;
        hfloginUserID.Value = loginUserID;

        #region BPM綁定主表資料欄位
        txtCalYM.XDataBind = txtCalYM.GetBPMBindingString(masterTable);
        txtATYM.XDataBind = txtATYM.GetBPMBindingString(masterTable);
        txtSDATE.XDataBind = txtSDATE.GetBPMBindingString(masterTable);
        txtEDATE.XDataBind = txtEDATE.GetBPMBindingString(masterTable);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);

        hidCoCodeName.XDataBind = hidCoCodeName.GetBPMBindingString(masterTable);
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
        lblABS028.XDataBind = lblABS028.GetBPMBindingString(d1Table);
        lblABS048.XDataBind = lblABS048.GetBPMBindingString(d1Table);
        lblABS042.XDataBind = lblABS042.GetBPMBindingString(d1Table);

        //lblMaternityWithoutSalary.XDataBind = lblMaternityWithoutSalary.GetBPMBindingString(d1Table);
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
        lblDEPTNO.XDataBind = lblDEPTNO.GetBPMBindingString(d1Table);
        lblDUTYNO.XDataBind = lblDUTYNO.GetBPMBindingString(d1Table);
        lblDCLASS.XDataBind = lblDCLASS.GetBPMBindingString(d1Table);
        lblDLEVEL.XDataBind = lblDLEVEL.GetBPMBindingString(d1Table);
        lblSIGNCODE.XDataBind = lblSIGNCODE.GetBPMBindingString(d1Table);
        lblFULLABS.XDataBind = lblFULLABS.GetBPMBindingString(d1Table);
        lblGENDER.XDataBind = lblGENDER.GetBPMBindingString(d1Table);
        lblEDUCODE.XDataBind = lblEDUCODE.GetBPMBindingString(d1Table);
        lblWORKYEARS.XDataBind = lblWORKYEARS.GetBPMBindingString(d1Table);
        lblLOCATION.XDataBind = lblLOCATION.GetBPMBindingString(d1Table);
        lblIO.XDataBind = lblIO.GetBPMBindingString(d1Table);
        lblYM.XDataBind = lblYM.GetBPMBindingString(d1Table);
        lbllastWorkDate.XDataBind = lbllastWorkDate.GetBPMBindingString(d1Table);

        lblXDATE.XDataBind = lblXDATE.GetBPMBindingString(d1Table);
        lblXTIME.XDataBind = lblXTIME.GetBPMBindingString(d1Table);
        lblXUSER.XDataBind = lblXUSER.GetBPMBindingString(d1Table);
        lblg_deptno.XDataBind = lblg_deptno.GetBPMBindingString(d1Table);

        lblABS043.XDataBind = lblABS043.GetBPMBindingString(d1Table);
        lblABS034.XDataBind = lblABS034.GetBPMBindingString(d1Table);
        lblABS035.XDataBind = lblABS035.GetBPMBindingString(d1Table);
        lblABS037.XDataBind = lblABS037.GetBPMBindingString(d1Table);
        lblABS038.XDataBind = lblABS038.GetBPMBindingString(d1Table);
        lblABS039.XDataBind = lblABS039.GetBPMBindingString(d1Table);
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
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="../../scripts/eForm/eform135.js?20250814005"></script>



        <script src="../../scripts/eForm/eform135/exceljs.min.js"></script>
    <script src="../../scripts/eForm/eform135/FileSaver.min.js"></script>
    <style>
        /* 部門名稱欄：吃掉剩下的空間 */
        .col-dept {
                width: 10em;             /* 每行大約能放 5 個中文字 */
            white-space: normal;    /* 允許換行 */
            word-break: break-all;  /* 長字強制換行 */
            text-align: center;     /* 可選：置中或靠左 */
        }
        .col-empname {
                width: 7em;             
            white-space: normal;    
            word-break: break-all;  
            text-align: center;     
        }
        /* 其他欄位：固定 2 字元寬 */
        .col-char2 {
            width: 2ch;        /* 大約兩個中文字/數字寬度 */
            text-align: center;
            white-space: nowrap;
            overflow: hidden;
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
                                <%=PageLangs.Get("EForm135_ym", "計薪年月")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <aspxform:XTextBox ID="hidCoCodeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XTextBox ID="txtCalYM" runat="server" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                <%=PageLangs.Get("EForm135_YYYYMM", "(格式YYYYMM)")%>
                                <button type="button" class="btn btn-secondary" onclick="excludeDeptChange();"><%= PageLangs.Get("eform135_label_Add","查詢") %></button>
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
                            <aspxform:XTextBox ID="txtRemark" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>          

                    </br>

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
                                 <th class="d-none" style="width: 100px;" id="thGno" runat="server"/>
                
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


<th class="tg-0pky table-warning col-grid5"><%= PageLangs.Get("eform135_NEW_PAY_HRS","新制特休換薪") %></th>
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
                                <td class="Tb-middle TBborder" style="display: none">
                                    <div>
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                    </div>
                                </td>
                                <td class="TBborder col-dept align-middle col-fixed" >
                                    <aspxform:XLabel ID="lbldeptabbv" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-fixed">
                                    <aspxform:XLabel ID="lblempno" runat="server" />
                                </td>
                                <td class="TBborder col-empname align-middle col-fixed" >
                                    <aspxform:XLabel ID="lblempnamec" runat="server" />
                                </td>
                                 <td class="TBborder col-char2 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS01" name="ProductPrice" runat="server"></aspxform:XLabel>
                                 </td>
                                <td class="TBborder col-char2 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS02" name="ProductPrice" runat="server"></aspxform:XLabel>
                                 </td>
                                <td class="TBborder col-char2 align-middle col-basic">
                                     <aspxform:XLabel ID="lblABS18" name="ProductPrice" runat="server"></aspxform:XLabel>
                                 </td>
                                <td class="TBborder col-char2 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS040" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS028" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS048" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS042" runat="server" />

                                </td>
                                <td class="TBborder col-char2 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS07" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS057" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS058" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS059" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS061" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-basic">
                                    <aspxform:XLabel ID="lblABS098" runat="server" />
                                </td>


<td class="TBborder col-char2 align-middle col-leave">
    <aspxform:XLabel ID="lblABS03" runat="server" />
</td>
<td class="TBborder col-char2 align-middle col-leave">
    <aspxform:XLabel ID="lblABS04" runat="server" />
</td>
<td class="TBborder col-char2 align-middle col-leave">
    <aspxform:XLabel ID="lblABS19" runat="server" />
</td>
<td class="TBborder col-char2 align-middle col-leave">
    <aspxform:XLabel ID="lblABS041" runat="server" />
</td>

                    <td class="TBborder col-char2 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS08" runat="server" />
                    </td>
                    <td class="TBborder col-char2 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS024" runat="server" />
                    </td>
                    <td class="TBborder col-char2 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS11" runat="server" />
                    </td>
                    <td class="TBborder col-char2 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS09" runat="server" />
                    </td>
                    <td class="TBborder col-char2 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS10" runat="server" />
                    </td>
                    <td class="TBborder col-char2 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS033" runat="server" />
                    </td>
                    <td class="TBborder col-char2 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS029" runat="server" />
                    </td>
                    <td class="TBborder col-char2 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS12" runat="server" />
                    </td>
                    <td class="TBborder col-char2 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS032" runat="server" />
                    </td>
                    <td class="TBborder col-char2 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS026" runat="server" />
                    </td>
                    <td class="TBborder col-char2 align-middle col-grid3">
                        <aspxform:XLabel ID="lblABS049" runat="server" />
                    </td>

                                <td class="TBborder col-char2 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS05" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS06" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS14" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS15" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS16" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS050" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS051" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS044" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS045" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS046" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS047" runat="server" />
                                </td>
                                <td class="TBborder col-char2 align-middle col-grid4">
                                    <aspxform:XLabel ID="lblABS036" runat="server" />
                                </td>

<td class="TBborder col-char2 align-middle col-grid5">
    <aspxform:XLabel ID="lblNEW_PAY_HRS" runat="server" />
</td>
<td class="TBborder col-char2 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS014" runat="server" />
</td>
<td class="TBborder col-char2 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS015" runat="server" />
</td>
<td class="TBborder col-char2 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS016" runat="server" />
</td>
<td class="TBborder col-char2 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS052" runat="server" />
</td>
<td class="TBborder col-char2 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS053" runat="server" />
</td>
<td class="TBborder col-char2 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS044" runat="server" />
</td>
<td class="TBborder col-char2 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS045" runat="server" />
</td>
<td class="TBborder col-char2 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS046" runat="server" />
</td>
<td class="TBborder col-char2 align-middle col-grid5">
    <aspxform:XLabel ID="lblOTTYPE4_ABS047" runat="server" />
</td>

<td style="display: none;">
    <aspxform:XLabel ID="lblDEPTNO" runat="server" />
        <aspxform:XLabel ID="lblDUTYNO" runat="server" />
        <aspxform:XLabel ID="lblDCLASS" runat="server" />
        <aspxform:XLabel ID="lblDLEVEL" runat="server" />
        <aspxform:XLabel ID="lblSIGNCODE" runat="server" />
        <aspxform:XLabel ID="lblFULLABS" runat="server" />
        <aspxform:XLabel ID="lblGENDER" runat="server" />
        <aspxform:XLabel ID="lblEDUCODE" runat="server" />
        <aspxform:XLabel ID="lblWORKYEARS" runat="server" />
        <aspxform:XLabel ID="lblLOCATION" runat="server" />
        <aspxform:XLabel ID="lblIO" runat="server" />
    <aspxform:XLabel ID="lblYM" runat="server" />
    <aspxform:XLabel ID="lbllastWorkDate" runat="server" />
    <aspxform:XLabel ID="lblXDATE" runat="server" />
    <aspxform:XLabel ID="lblXTIME" runat="server" />
    <aspxform:XLabel ID="lblXUSER" runat="server" />
    <aspxform:XLabel ID="lblg_deptno" runat="server" />
    <aspxform:XLabel ID="lblABS043" runat="server" />
    <aspxform:XLabel ID="lblABS034" runat="server" />
    <aspxform:XLabel ID="lblABS035" runat="server" />
    <aspxform:XLabel ID="lblABS037" runat="server" />
    <aspxform:XLabel ID="lblABS038" runat="server" />
    <aspxform:XLabel ID="lblABS039" runat="server" />
    </td>



                            </tr>
                        </tbody>
                    </table>







                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" HasOption="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" IsShowUploader="true"></uc3:uceFormFileUpload>
                        <%--<uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>--%>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                        </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
                <input type="hidden" id="hidFolio" runat="server" />
                <input type="hidden" id="Hidden1" runat="server">
                 <input type="hidden" id="Hidden2" runat="server">
                <input type="hidden" id="Hidden3" runat="server">
                <input type="hidden" id="Hidden4" runat="server" />
  <input type="hidden" id="hidCalYM" runat="server" />
            </div>

            <div>
                <input type="hidden" id="hfLoginUserCocode" runat="server">
                <input type="hidden" id="hfLoginUserCoAbbv" runat="server">
                <input type="hidden" id="hfJsonFormData" runat="server">
                 <input type="hidden" id="hfBpStation" runat="server">
                <input type="hidden" id="hfFolio" runat="server">
                <input type="hidden" id="hfATCDutyScript" runat="server">
                <input type="hidden" id="hfloginUserID" runat="server">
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
            fillDateInfoByCalYM(); // 填入欄位值
		


        });
        </script>

        <script>

            document.getElementById('btnExport').addEventListener('click', async function () {
                debugger;
                const tbl = document.getElementById('tableD1');

                //var coName = document.getElementById('hidCoCodeName').value;
                //var calYM = document.getElementById('hidCalYM').value;
                var calYM = $("#txtCalYM input").val()?.trim();
                var coName = $("#hfLoginUserCocode").val()?.trim();

                const workbook = new ExcelJS.Workbook();
                //const coName = document.getElementById('hidCoCodeName').value;
                //const calYM = document.getElementById('hidCalYM').value;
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


                    // ★ 移除 AW 欄 (只針對資料列, 不動第3列表頭)只有APPLY會多這列
                    if (rowIdx > 0 && reorderedCells.length >= 49) {
                        // AW = 第 49 欄 => index 48 (0-based)
                        reorderedCells.splice(48, 1);
                    }

                    reorderedCells.forEach((cell, colIdx) => {
                        const value = cell.innerText.trim();
                        const excelCell = sheet.getCell(rowIdx + 3, colIdx + 1); // 從第3列開始

                        // ➤ 處理表頭列
                        if (rowIdx === 0) {
                            excelCell.value = value;
                            excelCell.font = { bold: true };
                            return;
                        }

                        // ➤ 資料列（第4列開始）：
                        // 判斷哪些欄要轉為數字，可自行設定，例如從 D 欄以後轉數值
                        const isNumericColumn = colIdx >= 3; // C欄之後是數字欄（依實際欄位調整）
                        const numVal = parseFloat(value);
                        if (isNumericColumn && !isNaN(numVal)) {
                            excelCell.value = numVal;
                            excelCell.numFmt = '#,##0.00'; // ➤ 小數點兩位 + 千分位
                        } else {
                            excelCell.value = value;
                        }

                        //excelCell.value = isNumericColumn && !isNaN(numVal) ? numVal : value;
                    });
                });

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

                // ➤ 頁簽2：彙總（來源一樣是 tableD1，可依需求換來源）
                addTableToSheet(workbook, "彙總", tbl, coName, calYM);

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
                txtYMERROR: '<%= PageLangs.Get("eform135_txtYMERROR","請輸入有效的YYYYMM格式") %>',

                txtSDATEValue: '<%= PageLangs.Get("eform135_txtSDATEValue","考勤區間必填") %>',
                //attachmentCountValue: '<%= PageLangs.Get("eform135_attachmentCountValue","請附加檔案") %>',
                //attachFormValueValue: '<%= PageLangs.Get("eform135_attachFormValueValue","請附加表單") %>',
                //coSignTextareaValue: '<%= PageLangs.Get("eform135_coSignTextareaValue","請選擇會簽人員") %>',
            };

            var today = new Date();
            today.setMonth(today.getMonth() - 1); // 往前一個月
            var year = today.getFullYear();
            var month = today.getMonth() + 1; // JavaScript 月份是 0-11
            if (month < 10) month = "0" + month;

            var ym = year.toString() + month.toString();
            $("#<%= txtCalYM.ClientID %> input").val(ym); // 套用到 XTextBox
        });
    </script>

</body>


</html>
