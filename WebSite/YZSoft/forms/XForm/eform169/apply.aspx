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
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM169";
        var d1Table = "FRM169_D1";
        var srv = new FRM169Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform169_FormName", "矯正/預防措施要求單");
        lblDateTitle.InnerText = PageLangs.Get("eform169_date", "日期");
        lblPlaceTitle.InnerText = PageLangs.Get("eform169_Place", "地點");
        lblAuditTitle.InnerText = PageLangs.Get("eform169_Auditedpersonnel", "受稽核單位/人員");
        lblAccompanyTitle.InnerText = PageLangs.Get("eform169_Accompanying_personnel", "陪稽人員");
        lblClauseTitle.Text = PageLangs.Get("eform169_Provisions_System", "條文/系統");
        lblContentTitle.Text = PageLangs.Get("eform169_File_number_content", "文件編號內容");
        lbltxtFaultMemoNote.Text = PageLangs.Get("eform169_FaultMemoNote", "若欄位不足可以附件方式說明");
        lblFaultMemoTitle.InnerText = PageLangs.Get("eform169_Condition_description", "狀況說明");
        btnAdd.InnerText = PageLangs.Get("eform169_Add_new_items", "新增項目");

        dtpAuditDate.XDataBind = dtpAuditDate.GetBPMBindingString(masterTable);
        txtAuditPlace.XDataBind = txtAuditPlace.GetBPMBindingString(masterTable);
        txtFaultMemo.XDataBind = txtFaultMemo.GetBPMBindingString(masterTable);
        atcAuditEmpno.XDataBindText = atcAuditEmpno.GetBPMBindingString(tableName: masterTable, colName: "AuditDeptEmpName");
        atcAuditEmpno.XDataBindValue = atcAuditEmpno.GetBPMBindingString(tableName: masterTable, colName: "AuditEmpno");
        atcAccompany.XDataBindText = atcAccompany.GetBPMBindingString(tableName: masterTable, colName: "AccompanyName");
        atcAccompany.XDataBindValue = atcAccompany.GetBPMBindingString(tableName: masterTable, colName: "Accompany");

        hidAuditCoCode.XDataBind = hidAuditCoCode.GetBPMBindingString(masterTable);
        hidAuditDeptno.XDataBind = hidAuditDeptno.GetBPMBindingString(masterTable);
        hidAuditDeptName.XDataBind = hidAuditDeptName.GetBPMBindingString(masterTable);
        hidAuditEmpName.XDataBind = hidAuditEmpName.GetBPMBindingString(masterTable);
        hidAuditDeptEmpName.XDataBind = hidAuditDeptEmpName.GetBPMBindingString(masterTable);


        tableD1.SetGridAttr(d1Table);
        ddlClause.XDataBind = ddlClause.GetBPMBindingString(d1Table);
        txtContent.XDataBind = txtContent.GetBPMBindingString(d1Table);
        hidClauseName.XDataBind = hidClauseName.GetBPMBindingString(d1Table);
        hidTitleKey.XDataBind = hidTitleKey.GetBPMBindingString(d1Table);
        hidBpRoleID.XDataBind = hidBpRoleID.GetBPMBindingString(d1Table);

        hidClauseName.Express = string.Format("javascript('ClauseNameValueChange',{0})", ddlClause.XDataBind);
        hidTitleKey.Express = string.Format("javascript('TitleKeyValueChange',{0})", ddlClause.XDataBind);
        hidBpRoleID.Express = string.Format("javascript('BproleIDValueChange',{0})", ddlClause.XDataBind);

        var Clause = srv.GetClause(LoginUser.CoCode);
        ddlClause.Items.Add(new ListItem(PageLangs.Get(string.Format("eform169_ddlItem"), "請選擇…"), ""));
        foreach(var item in Clause)
        {
            if(item.ClauseName=="其他")
            {
                item.ClauseName=PageLangs.Get("eform169_ddlTrackConfirm4", "其他");
            }
            ListItem listitem = new ListItem(item.ClauseName, item.Clause);
            listitem.Attributes.Add("titlekey", item.TitleKey);
            listitem.Attributes.Add("bproleid", item.BpRoleID);
            ddlClause.Items.Add(listitem);
        }
        Bind(srv);//資料綁定autoComplete

    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM169Service srv)
    {
        atcAuditEmpno.DataSource = srv.GetAuditEmpno(LoginUser.CoCode);
        atcAuditEmpno.DataBind();
        atcAccompany.DataSource = srv.GetAccompany(LoginUser.CoCode);
        atcAccompany.DataBind();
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
     <script src="../../scripts/eForm/eform169.js?20231123"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <div class="mt-4">
                       
                        <table class="table table-bordered ">
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <label  ID="lblDateTitle" runat="server"/>
                                   
                                </td>
                                <td class="col-10 TBborder text-left">
                                                                                                            
                                    <aspxform:XDateTimePicker ID="dtpAuditDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                                                                            
                               
                                          
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                     <label  ID="lblPlaceTitle" runat="server"/>
                                   
                                </td>
                                 <td class="col-10 TBborder text-left align-middle">
                                  
                                    <aspxform:XTextBox ID="txtAuditPlace" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" ></aspxform:XTextBox>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                     <label  ID="lblAuditTitle" runat="server"/>
               
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                     <div class="col-4 text-left">
                                    <cc1:AutoComplete ID="atcAuditEmpno" runat="server" ValueField="empno" TextField="deptempnamec" SearchField="empno,empnamec,deptno,deptabbv,deptempnamec" OnClientSelectedValueChanged="atcAuditValueChange">
                                         <Columns>
                                             <cc1:AutoCompleteColumn BaseFieldName="deptabbv" Title="部門名稱" Width="250px" />
                                             <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="中文姓名" Width="100px" />
                                         </Columns>
                                     </cc1:AutoComplete>
                                         </div>
                                     <aspxform:XTextBox ID="hidAuditCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                     <aspxform:XTextBox ID="hidAuditDeptno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                     <aspxform:XTextBox ID="hidAuditDeptName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                     <aspxform:XTextBox ID="hidAuditEmpName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                     <aspxform:XTextBox ID="hidAuditDeptEmpName" runat="server" HiddenInput="true"></aspxform:XTextBox>

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                     <label  ID="lblAccompanyTitle" runat="server"/>
                                   
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <div class="col-3 text-left">
                                    <cc1:AutoComplete ID="atcAccompany" runat="server" ValueField="empno" TextField="empnamec" SearchField="empno,empnamec" >
                                        <Columns>
                                            <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="中文姓名" Width="100px" />
                                        </Columns>                                   
                                    </cc1:AutoComplete>
                                        </div>
                                </td>
                            </tr>
                        </table>
                    </div>

                    <div class="mt-4">
                        <table id="tableD1" runat="server" class="table table-bordered">
                            <thead>
                                <tr class="text-center table-secondary">
                                    <td class="TBborder align-middle" style="width:5%">
                                       
                                     </td>
                                    <td class="TBborder align-middle col-3">
                                        <aspxform:XLabel ID="lblClauseTitle" runat="server"></aspxform:XLabel>
                                    </td>
                                    <td class="TBborder align-middle col-7">
                                        <aspxform:XLabel ID="lblContentTitle" runat="server"></aspxform:XLabel>
                                    </td>
                                     <td id="DelD1ItemTitle" class="TBborder align-middle" style="display:none;width:5%">
                                        
                                     </td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr id="rowD1" class="bg-white text-center">
                                    <td class="Tb-middle TBborder">
                                        <div>
                                            <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%' ></aspxform:XGridLineNo>
                                        </div>
                                    </td>
                                    <td class="TBborder col-3">
                                         <aspxform:XDropDownList ID="ddlClause" runat="server">
                                             
                                         </aspxform:XDropDownList>
                                         <aspxform:XTextBox ID="hidClauseName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                         <aspxform:XTextBox ID="hidTitleKey" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                         <aspxform:XTextBox ID="hidBpRoleID" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                    </td>
                                    <td class="align-middle TBborder col-7">
                                        <aspxform:XTextBox ID="txtContent" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"  TextMode="MultiLine" Rows="3"></aspxform:XTextBox>
                                    </td>
                                   
                                    <td name="DelD1Item" class="align-middle TBborder" style="display:none">
                                        <a onclick="delD1Row(this);" style="cursor: pointer;">
                                        <img src="../../images/eform/trash.gif" style="border-width: 0px;">
                                        </a>
                                      
                                    </td>
                                </tr>


                            </tbody>
                            <tfoot>
                                <tr class="bg-white text-center ">
                                    <td id="AddD1Item" class="tg-0pky TBLastborder" colspan="3">
                                        <button id="btnAdd" runat="server" type="button" class="btn btn-secondary" onclick="addD1Row()"></button>
                                    </td>
                                </tr>

                            </tfoot>
                        </table>

                        <table class="table table-bordered ">
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <label  ID="lblFaultMemoTitle" runat="server"/>
                                   
                                </td>
                                  <td class="col-10 TBborder text-left">

                                    <aspxform:XLabel ID="lbltxtFaultMemoNote" runat="server" CssClass="TableText font-red"></aspxform:XLabel><br />
                                   <aspxform:XTextBox ID="txtFaultMemo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"  TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
                               </td>
                            </tr>

                        </table>
                    </div>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server" ReadOnly="false" IsShowUploader="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory id="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment id="uceFormComment" runat="server"></uc3:uceFormComment>
                        <uc3:ucFlowMetro id="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply id="uceFormApply" runat="server"></uc3:uceFormApply>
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
            return applyDoTransaction(data,0);
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return applyDoTransaction(data,1);
		}
		
        TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApplyShowUI();
        });
            validateMsg = {
                NoDateValue: '<%= PageLangs.Get("eform169_validate_NoDateValue","日期為必填！") %>',
                NoPlaceValue: '<%= PageLangs.Get("eform169_validate_NoplaceValue","地點為必填！") %>',
                NoAuditValue: '<%= PageLangs.Get("eform169_validate_No_audited_personValue","受稽核單位/人員為必填！") %>',
                NoFaultMemoValue: '<%= PageLangs.Get("eform169_validate_NoCondition_descriptionValue","狀況說明為必填！") %>',
                NOValue: '<%= PageLangs.Get("eform169_NO","第") %>',
                NoClauseValue: '<%= PageLangs.Get("eform169_validate_NoArticlesystemValue","條文/系統與文件編號內容資料必須填寫完整!") %>',
                ReClauseValue: '<%= PageLangs.Get("eform169_validate_ReClauseValue","條文/系統不能重複!") %>',
                
         };
        </script>
    </form>
</body>
</html>
