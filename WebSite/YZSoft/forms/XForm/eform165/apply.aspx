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
        var masterTable = "FRM165";
        var d1Table = "FRM165_D1";
        var srv = new FRM165Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform165_FormName", "專利新案申請單");
        lblTopicTitle.InnerText=PageLangs.Get("eform165_Topic", "主旨");
        lblContextTitle.InnerText=PageLangs.Get("eform165_Context", "說明");
        btnAdd.InnerText = PageLangs.Get("eform165_Add", "新增申請");
        btnDel.InnerText=PageLangs.Get("eform165_Delete", "刪除");

        txtTopic.XDataBind = txtTopic.GetBPMBindingString(masterTable);
        txtContext.XDataBind = txtContext.GetBPMBindingString(masterTable);
        hidLegalIPR.XDataBind = hidLegalIPR.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        ddlPT_NationID.XDataBind = ddlPT_NationID.GetBPMBindingString(d1Table);
        hidPT_NationName.XDataBind = hidPT_NationName.GetBPMBindingString(d1Table);
        txtPT_Name.XDataBind = txtPT_Name.GetBPMBindingString(d1Table);
        txtPT_Inventor.XDataBind = txtPT_Inventor.GetBPMBindingString(d1Table);
        txtPT_Owner.XDataBind = txtPT_Owner.GetBPMBindingString(d1Table);
        hidPT_ManualName.XDataBind = hidPT_ManualName.GetBPMBindingString(d1Table);
        attFileID.XDataBind = attFileID.GetBPMBindingString(tableName: "FRM165_D1", colName: "PT_ManualFileID");

        hidPT_NationName.Express = string.Format("javascript('NationValueChange',{0})", ddlPT_NationID.XDataBind);
        attFileID.HiddenExpress = string.Format("javascript('FileUpdateShow',{0})", attFileID.XDataBind);
        hidLegalIPR.Text=srv.GetLegal_IPR(LoginUser.CoCode);
        var nations = srv.GetNations();
        ddlPT_NationID.Items.Add(new ListItem { Value = "", Text = "" });
        foreach (var item in nations)
        {
            ddlPT_NationID.Items.Add(new ListItem { Value = item.SID, Text = PageLangs.Get(string.Format("eform165_Nation_{0}", item.SID), item.NationName)});
        }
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
    <script src="../../scripts/eForm/eform165.js?20240517"></script>
   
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
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <label  ID="lblTopicTitle" runat="server"/>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtTopic" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <label  ID="lblContextTitle" runat="server"/>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtContext" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
                        </div>
                    </div>
                    <br />
                    <table class="table table-bordered" id="tableD1" runat="server">
                        <thead>
                            <tr class="text-center table-secondary">
                                    <td class="TBborder align-middle" style="display: none; width: 10%"></td>
                                    <td class="TBborder align-middle" style="display: none;">
                                    </td>
                                  
                                    <td class="TBborder align-middle" style="display: none; width: 10%"></td>
                                </tr>

                        </thead>
                        <tbody>
                            <tr id="rowD1" class="bg-white text-center">
                                 <td name="D1ItemId" class="Tb-middle TBborder bg-yellow" style="display: none; width: 10%">
                                        <div>
                                            <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                        </div>
                                    </td>
                                <td class="TBborder" style="padding:0px">
                                     <div class="row TBborder">
                                             <div class="col-2 Title bg-gray">
                                                 <span class="font-red">*</span>
                                                 <label name="lblPT_NationTitle" runat="server"/>  
                                             </div>
                                             <div class="col-10 col-sm-2 ContentB">
                                                 
                                                  <aspxform:XDropDownList ID="ddlPT_NationID" runat="server">
                                                     </aspxform:XDropDownList>
                                                     <aspxform:XTextBox ID="hidPT_NationName" runat="server" HiddenInput="true"></aspxform:XTextBox>                                                    
                                             </div>
                                         </div>

                                    <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                                <span class="font-red">*</span>
                                                <label name="lblPT_NameTitle" runat="server"/>
                                            </div>
                                            <div class="col-10 ContentB">
                                              <aspxform:XTextBox ID="txtPT_Name" CssClass="w-100" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                            </div>
                                        </div>

                                     <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                                <span class="font-red">*</span>
                                                 <label name="lblPT_InventorTitle" runat="server"/>      
                                            </div>
                                            <div class="col-10 ContentB">
                                              <aspxform:XTextBox ID="txtPT_Inventor" CssClass="w-100" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                            </div>
                                        </div>

                                     <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                                <span class="font-red">*</span>
                                                <label name="lblPT_OwnerTitle" runat="server"/>
                                            </div>
                                            <div class="col-10 ContentB">
                                              <aspxform:XTextBox ID="txtPT_Owner" CssClass="w-100" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                            </div>
                                        </div>

                                    <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                                <span class="font-red">*</span>
                                                <label name="lblPT_ManualNameTitle" runat="server"/>
       
                                            </div>
                                            <div class="col-10 ContentB">
                                             <aspxform:XAttachments ID="attFileID" runat="server" Width="100%"></aspxform:XAttachments>
                                                <aspxform:XTextBox ID="hidPT_ManualName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                            </div>
                                        </div>

                                   

                                </td>
                                <td name="DelD1Item" class="align-middle" style="display: none; width: 10%">
                                        <button id="btnDel" runat="server" type="button" class="btn btn-danger" onclick="delD1Row(this);"/>
                                       

                                    </td>

                               
                            </tr>
                        </tbody>
                        <tfoot>
                            <tr class="bg-white text-center ">
                                    <td id="AddD1Item" class="tg-0pky TBLastborder">
                                        <button id="btnAdd" runat="server" type="button" class="btn btn-secondary" onclick="addD1Row()"/>
                                    </td>
                                </tr>

                          
                        </tfoot>
                    </table>
                <aspxform:XTextBox ID="hidLegalIPR" runat="server" HiddenInput="true"></aspxform:XTextBox>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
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
            return applyDoTransaction(data,0);
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return applyDoTransaction(data,1);
		}
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApplyShowUI();
            TOPCO.lockRejectForm();
        });
            validateMsg = {
                NoTopicValue: '<%= PageLangs.Get("eform165_validate_txtTopicValue","主旨為必填！") %>',
                NoContextValue: '<%= PageLangs.Get("eform165_validate_txtContextVaule","說明為必填！") %>',
                NoNationValue: '<%= PageLangs.Get("eform165_validate_ddlPT_NationIDValue","請選擇要申請的國別資料！") %>',
                NoNameValue: '<%= PageLangs.Get("eform165_validate_txtPT_NameValue","專利名稱為必填！") %>',
                NoInventorValue: '<%= PageLangs.Get("eform165_validate_txtPT_InventorValue","發明人為必填！") %>',
                NoOwnerValue: '<%= PageLangs.Get("eform165_validate_txtPT_OwnerValue","所有權人為必填！") %>',
                NoManualNameValue: '<%= PageLangs.Get("eform165_validate_txtPT_ManualNameValue","專利說明書為必填！") %>',
                ReNationValue: '<%= PageLangs.Get("eform165_validate_nationUniqueValid","國別不能重複！") %>',
                NationValue: '<%= PageLangs.Get("eform165_Nation","國別") %>',
                NameValue: '<%= PageLangs.Get("eform165_Name","專利名稱") %>',
                InventorValue: '<%= PageLangs.Get("eform165_Inventor","發明人") %>',
                OwnerValue: '<%= PageLangs.Get("eform165_Owner","所有權人") %>',
                ManualNameValue: '<%= PageLangs.Get("eform165_ManualName","專利說明書") %>',

            };
        </script>
    </form>
</body>
</html>
