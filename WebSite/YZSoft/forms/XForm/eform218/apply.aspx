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
        //var preSiteURL = "https://portaldev.topco-global.com";
        var preSiteURL = new Topco.DAL.ConfigService().GetSetting("PreSiteURL");
        var url = preSiteURL + "/CommonApi/api/SharedFile?FileId=/202212/103534260.xls&Type=bpm&FileName=郵政表收件範例.xls";
        downloadXLS.HRef = url;

        #region BPM綁定主表資料欄位
        txtYM.XDataBind = txtYM.GetBPMBindingString(masterTable);
        hidSalaryKind.XDataBind = hidSalaryKind.GetBPMBindingString(masterTable);
        rblSalaryKindId.XDataBind = rblSalaryKindId.GetBPMBindingString(masterTable);
        txtSalayrName.XDataBind = txtSalayrName.GetBPMBindingString(masterTable);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);

        atcTest.XDataBindText = atcTest.GetBPMBindingString(tableName: d1Table, colName: "TestName");
        atcTest.XDataBindValue = atcTest.GetBPMBindingString(tableName: d1Table, colName: "TestID");
        atcTest.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號")});
        atcTest.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });

        ddlTestEmp.XDataBind = ddlTestEmp.GetBPMBindingString(masterTable);


        
        atcExcludeDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptno", Title = PageLangs.Get("eform094_ExcludeDeptNo", "部門代號") });
        atcExcludeDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "deptabbv", Title = PageLangs.Get("eform094_ExcludeDept", "部門名稱") });
        atcExcludeDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號")});
        atcExcludeDept.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });
        atcExcludeDept.DataSource = srv.GetExcludeDeptData(LoginUser.CoCode);
        atcExcludeDept.DataBind();

        #endregion

        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);

        //ddlTestEmpD1.XDataBind = ddlTestEmpD1.GetBPMBindingString(d1Table);
        //txtToAddress.XDataBind = txtToAddress.GetBPMBindingString(d1Table);

        //atcTo.XDataBindText = atcTo.GetBPMBindingString(tableName: d1Table, colName: "ToName");
        //atcTo.XDataBindValue = atcTo.GetBPMBindingString(tableName: d1Table, colName: "ToID");
        //atcTo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號")});
        //atcTo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });

        txtAmt.XDataBind = txtAmt.GetBPMBindingString(d1Table);

        txtRemitDeptNo.XDataBind = txtRemitDeptNo.GetBPMBindingString(d1Table);
        txtRemitDept.XDataBind = txtRemitDept.GetBPMBindingString(d1Table);
        txtRemitEmpNo.XDataBind = txtRemitEmpNo.GetBPMBindingString(d1Table);
        txtRemitEmpName.XDataBind = txtRemitEmpName.GetBPMBindingString(d1Table);
        
        #endregion

        Bind(srv);

    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM218Service srv)
    {
        ////取得費用分攤部門
        //atcFromName.DataSource = srv.GetDeptData(LoginUser.CoCode);//service裡面的sql
        //atcFromName.DataBind();
        //atcTo.DataSource = srv.GetEmp(LoginUser.CoCode);
        //atcTo.DataBind();
        //後續加入撈取部門GetDept
        //atc.DataSource = srv.GetDept(LoginUser.CoCode);
        //atc.DataBind();

        ddlTestEmp.DataSource = srv.GetEmp(LoginUser.CoCode);//測試
        ddlTestEmp.DataBind();
        //ddlTestEmpD1.DataSource = srv.GetDept(LoginUser.CoCode);//測試
        //ddlTestEmpD1.DataBind();

        atcTest.DataSource = srv.GetEmp(LoginUser.CoCode);//測試
        atcTest.DataBind();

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
    <script src="../../scripts/eForm/eform218.js?20231129001"></script>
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

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm218_MailTypeID", "計薪年月")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <aspxform:XTextBox ID="txtYM" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                </div>

                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm218_AcceptDate", "類型")%>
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
                                <%=PageLangs.Get("EForm218_AcceptDate", "名稱")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox id="txtSalayrName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_receive", "測試atc")%>                         
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <cc1:AutoComplete ID="atcTest" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec">
                            </cc1:AutoComplete>
                        </div>
                   
                        <div class="col-2 Title bg-gray">	
                                       <%=PageLangs.Get("EForm112_receive", "測試ddl")%>       
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XDropDownList ID="ddlTestEmp" runat="server" DataValueField="empno" DataTextField="empnamec" Width="100px"></aspxform:XDropDownList>
                        </div>
                    </div>      
                    
                    <div class="row TBborder" >
                        <div class="col-10 ContentB">
                            <div class="col-2 tr-box" id ="divAddedRevisions" >
                                <%--<button class="btn btn-secondary text-start" runat="server" id="btnAdd"  type="button" onclick="addD1Row();"><%= PageLangs.Get("eform218_AddedRevisions","增加明細") %></button>--%>
                            </div>
                                </div>
                     <div class="col-2 tr-box">
                            <div class="col-2 tr-box">
                            </div>
                            <div class="col-2 tr-box">
                                </div>
                            <div class="col-4 tr-box" id ="divimportdRevisions" >
                                <td class="text-start">
          <%--<aspxform:XExcelDataImportButton id="XExcelDataImportButton2" runat="server" text="匯入"  Width="78px" ColumnCount="2" XClass="YZSoft.Forms.Field.ExcelDataImportButton" PopupWndWidth="-1" PopupWndHeight="-1" UseSubmitBehavior="False" Height="45px" DataMap="A->BPMFORMDBConnString:FRM218_D1.ToName;B->BPMFORMDBConnString:FRM218_D1.ToID">
          </aspxform:XExcelDataImportButton>--%>
     
                                    <aspxform:XExcelDataImportButton id="XExcelDataImportButton2" runat="server" text="匯入"  Width="78px" ColumnCount="2" XClass="YZSoft.Forms.Field.ExcelDataImportButton" PopupWndWidth="-1" PopupWndHeight="-1" UseSubmitBehavior="False" Height="45px" DataMap="A->BPMFORMDBConnString:FRM218_D1.RemitDeptNo;B->BPMFORMDBConnString:FRM218_D1.RemitDept;C->BPMFORMDBConnString:FRM218_D1.RemitEmpNo;D->BPMFORMDBConnString:FRM218_D1.RemitEmpName;E->BPMFORMDBConnString:FRM218_D1.Amt">
          </aspxform:XExcelDataImportButton>
                                </td>
                                </div>
                          
                        </div>
                    </div>

                    <div class="row TBborder" >
                        <div class="col-10 ContentB">
                                    <cc1:AutoComplete ID="atcExcludeDept" runat="server" TextField="text" ValueField="deptno" OnClientSelectedValueChanged="tempRemitDept"></cc1:AutoComplete>
                                </div>
                                <div class="col-2 ContentB">
                                    <button type="button" class="btn btn-secondary" onclick="excludeDeptChange();"><%= PageLangs.Get("eform094_label_Add","加入") %></button>
                                </div>
                        </div>
                

                    <div id="divAtcSourceData">
    <table class="table table-bordered" id="tableD1" runat="server">
        <thead class="table-secondary">
            <tr>
                <th class="tg-0pky table-warning" style="padding:10px"><%= PageLangs.Get("eform14_DocSeq","序號") %></th>
                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform218_ToName","部門代碼") %></th>
                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform218_ToAddress","部門名稱") %></th>
                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform218_ToName","工號") %></th>
                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform218_ToAddress","姓名") %></th>
                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform218_Remark","金額") %></th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>
                    <aspxform:XGridLineNo ID="xgdDocSeq" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                </td>
                <td class="tg-0pky table-light" style="background-color:white">
                    <aspxform:XTextBox ID="txtRemitDeptNo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>

                </td>
                <td class="tg-0pky table-light" style="background-color:white">
                    <aspxform:XTextBox ID="txtRemitDept" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                </td>
                <td class="tg-0pky table-light" style="background-color:white">
                    <aspxform:XTextBox ID="txtRemitEmpNo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                </td>
                <td class="tg-0pky table-light" style="background-color:white">
                    <aspxform:XTextBox ID="txtRemitEmpName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                </td>
                <td class="tg-0pky table-light" style="background-color:white">
                    <aspxform:XTextBox ID="txtAmt" runat="server" BorderColor="#DCDCDC" BorderWidth="1" ></aspxform:XTextBox>
                </td>
                <td class="text-start" style="background-color:white">
                    <button class="btn btn-secondary" type="button" onclick="delD1Row(this);"><%=PageLangs.Get("Delete", "刪除") %></button>
                </td>
            </tr>
        </tbody>
    </table>
</div>

                    

                    <div class="row TBborder mb-4">
                        <div class="col-2 Title bg-light-gray">
                            <%= PageLangs.Get("eform094_label_ExcludeDept","排除部門") %>
                        </div>
                        <div class="col-10 ContentB">
                            <div class="row w-80 ContentB">
                                
                                <div class="col-12 ContentB">
                                    <table id="table1" runat="server" class="w-100">
                                        <tbody>
                                            <tr>
                                                <th style="background: #f6f6f6;">#</th>
                                                <th style="background: #f6f6f6;"><%= PageLangs.Get("eform094_ExcludeCoCode", "公司代號") %></th>
                                                <th style="background: #f6f6f6;"><%= PageLangs.Get("eform094_ExcludeCo", "公司名稱") %></th>
                                                <th style="background: #f6f6f6;"><%= PageLangs.Get("eform094_ExcludeDeptNo", "部門代號") %></th>
                                                <th style="background: #f6f6f6;"><%= PageLangs.Get("eform094_ExcludeDept", "部門名稱") %></th>
                                                <th style="background: #f6f6f6;"></th>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <aspxform:XGridLineNo ID="XGridLineNo1" BorderWidth="1" runat="server" Width="100%" TextAlign="Center" BorderStyle="None"></aspxform:XGridLineNo>
                                                </td>
                                                <td>
                                                    <aspxform:XLabel ID="lblExcludeCoCode" runat="server"></aspxform:XLabel>
                                                </td>
                                                <td>
                                                    <aspxform:XLabel ID="lblExcludeCo" runat="server"></aspxform:XLabel>
                                                </td>
                                                <td>
                                                    <aspxform:XLabel ID="lblExcludeDeptNo" runat="server"></aspxform:XLabel>
                                                </td>
                                                <td>
                                                    <aspxform:XLabel ID="lblExcludeDept" runat="server"></aspxform:XLabel>
                                                </td>
                                                <td>
                                                    <a onclick="removeD1(this);" style="cursor: pointer;">
                                                        <img src="../../images/eform/trash.gif" style="border-width: 0px;">
                                                        <span style="padding-left: 2px;"><%= PageLangs.Get("eform094_Delete", "刪除") %></span>
                                                    </a>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="not007">
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm218_caption", "注意事項：")%>
                        </h2>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm218_caption_1", "1、選擇津貼/代扣款, 金額只需輸入正數, 代扣會自動轉換為扣項。")%>
                        </p>
                        
                            </div>
                    <div class="not007">
                        <p style="text-align: left">
<%--<a href="https://portaldev.topco-global.com/CommonApi/api/SharedFile?FileId=/202212/103534260.xls&Type=bpm&FileName=郵政表收件範例.xls" runat="server" id="downloadXLS" Target="_blank" download="郵政表收件範例下載.xls">郵政表收件範例下載 </a>--%>
                            
                            <a href="url2" runat="server" id="downloadXLS">點此下載Excel匯入範例</a>
                        </p>
                    </div>

                    <h2 class="SubTitle"><%=PageLangs.Get("EForm218_caption", "備註")%></h2>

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
            if (rows.length === 0 && agent.findGridFromTableName('', 'FRM094_D1') !== undefined) agent.findGridFromTableName('', 'FRM094_D1').clearBlocks();

            TOPCO.lockRejectForm();

        });
        </script>
    </form>


    <script type="text/javascript">
        $(document).ready(function () {
            //必填欄位
            validateMsg = {

                <%--overTimeMsg: '<%= PageLangs.Get("eform218_validate_overTimeValue","超過三點不能發起今天日期!") %>',--%>
            };
        });
    </script>

</body>


</html>
