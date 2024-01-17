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
        var masterTable = "FRM163";
        var d1Table = "FRM163_D1";
        var srv = new FRM163Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform163_FormName", "商標新案申請單");
        lblTopicTitle.InnerText=PageLangs.Get("eform163_Purpose", "主旨");
        lblContextTitle.InnerText=PageLangs.Get("eform163_illustrate", "說明");
        btnAdd.InnerText = PageLangs.Get("eform163_Add_new_items", "新增申請");
        btnDel.InnerText=PageLangs.Get("eform163_D1DelItem", "刪除");
        txtTM_Color.Text = PageLangs.Get("eform163_Inkcolor", "墨色");

        txtTopic.XDataBind = txtTopic.GetBPMBindingString(masterTable);
        txtContext.XDataBind = txtContext.GetBPMBindingString(masterTable);
        hidLegalIPR.XDataBind = hidLegalIPR.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        ddlTM_NationID.XDataBind = ddlTM_NationID.GetBPMBindingString(d1Table);
        hidTM_NationName.XDataBind = hidTM_NationName.GetBPMBindingString(d1Table);
        txtTM_Name.XDataBind = txtTM_Name.GetBPMBindingString(d1Table);
        txtTM_Color.XDataBind = txtTM_Color.GetBPMBindingString(d1Table);
        attFileID.XDataBind = attFileID.GetBPMBindingString(tableName: "FRM163_D1", colName: "TM_LogoFileID");
        hidTM_LogoName.XDataBind = hidTM_LogoName.GetBPMBindingString(d1Table);
        hidTM_LogoName.XDataBind = hidTM_LogoName.GetBPMBindingString(d1Table);
        txtTM_Products.XDataBind = txtTM_Products.GetBPMBindingString(d1Table);
        hidLegalIPR.Text=srv.GetLegal_IPR(LoginUser.CoCode);
        var Nation = srv.GetNation();
        ddlTM_NationID.Items.Add(new ListItem("", ""));
        foreach(var item in Nation)
        {
            item.NationName=PageLangs.Get("eform163_Nation"+item.SID, item.NationName);
            ListItem listitem = new ListItem(item.NationName, item.SID);
            ddlTM_NationID.Items.Add(listitem);
        }
         attFileID.HiddenExpress = string.Format("javascript('FileUpdateShow',{0})", attFileID.XDataBind);
         hidTM_NationName.Express = string.Format("javascript('NationNameValueChange',{0})", ddlTM_NationID.XDataBind);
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
     <script src="../../scripts/eForm/eform163.js?20240117"></script>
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
                             <aspxform:XTextBox ID="txtTopic" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  CssClass="w-100" ></aspxform:XTextBox>
                         </div>
                     </div>
                     <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                             <label  ID="lblContextTitle" runat="server"/>
       
                         </div>
                         <div class="col-10 ContentB">
                             <aspxform:XTextBox ID="txtContext" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  Rows="6" CssClass="w-100" TextMode="MultiLine"></aspxform:XTextBox>
                         </div>
                     </div>

                    <div class="mt-4">
                        <table id="tableD1" runat="server" class="table table-bordered">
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
                                                    <label name="lblTM_NationTitle" runat="server"/>
       
                                             </div>
                                             <div class="col-10 col-sm-2 ContentB">
                                                 
                                                  <aspxform:XDropDownList ID="ddlTM_NationID" runat="server">
                                                     </aspxform:XDropDownList>
                                                     <aspxform:XTextBox ID="hidTM_NationName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                                     
                                             </div>
                                         </div>
                                        <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                                <span class="font-red">*</span>
                                                      <label name="lblTM_NameTitle" runat="server"/>
       
                                            </div>
                                            <div class="col-10 ContentB">
                                              <aspxform:XTextBox ID="txtTM_Name" CssClass="w-100" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                            </div>
                                        </div>
                                       <div class="row TBborder">
                                          <div class="col-2 Title bg-gray">
                                              <span class="font-red">*</span>
                                                 <label name="lblTM_ColorTitle" runat="server"/>
       
                                          </div>
                                          <div class="col-10 col-sm-2 ContentB">
                                                <aspxform:XTextBox ID="txtTM_Color" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                          </div>
                                      </div>
                                         <div class="row TBborder">
                                            <div class="col-2 Title bg-gray">
                                                <span class="font-red">*</span>
                                                                                      <label name="lblTM_LogoTitle" runat="server"/>
       
                                            </div>
                                            <div class="col-10 ContentB">                                                

                                                                                       <aspxform:XAttachments ID="attFileID" runat="server" Width="100%"></aspxform:XAttachments>
                                                                                    <aspxform:XTextBox ID="hidTM_LogoName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                            </div>
                                        </div>
                                          <div class="row TBborder">
                                             <div class="col-2 Title bg-gray">
                                                 <span class="font-red">*</span>
                                                                                        <label name="lblTM_ProductsTitle" runat="server"/>
       
                                             </div>
                                             <div class="col-10 ContentB">
                                                                                       <aspxform:XTextBox ID="txtTM_Products" CssClass="w-100" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Rows="6" TextMode="MultiLine" />
                                             </div>
                                         </div>
                                    </td>
                                  

                                    <td name="DelD1Item" class="align-middle" style="display: none; width: 10%">
                                        <button id="btnDel" runat="server" type="button" class="btn btn-danger" onclick="delD1Row(this);"></button>
                                       

                                    </td>
                                </tr>


                            </tbody>
                            <tfoot>
                                <tr class="bg-white text-center ">
                                    <td id="AddD1Item" class="tg-0pky TBLastborder">
                                        <button id="btnAdd" runat="server" type="button" class="btn btn-secondary" onclick="addD1Row()"></button>
                                    </td>
                                </tr>

                            </tfoot>
                        </table>

                      
                    </div>
                    <aspxform:XTextBox ID="hidLegalIPR" runat="server" HiddenInput="true"></aspxform:XTextBox>
                     <div class="mt-4">
                    <uc3:ucSelectCoSign id="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                    <uc3:uceFormFileUpload id="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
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
            TOPCO.lockRejectForm();
        });

            validateMsg = {
                NoTopicValue: '<%= PageLangs.Get("eform163_validate_NoSubject","主旨為必填！") %>',   
                NoContextValue: '<%= PageLangs.Get("eform163_validate_NoDescription","說明為必填！") %>', 
                NationValue: '<%= PageLangs.Get("eform163_Country","國別") %>',
                NameValue: '<%= PageLangs.Get("eform163_TradeName","商標名稱") %>',
                ColorValue: '<%= PageLangs.Get("eform163_TrademarkColor","商標顏色") %>',
                LogoValue: '<%= PageLangs.Get("eform163_TrademarkGraphics","商標圖形") %>',
                ProductsValue: '<%= PageLangs.Get("eform163_Product","使用產品") %>',
                NoNationValue: '<%= PageLangs.Get("eform163_validate_NoCountryValue","請選擇要申請的國別資料！") %>',   
                NoNameValue: '<%= PageLangs.Get("eform163_validate_NoTrademarkNameValue","商標名稱為必填！") %>', 
                NoColorValue: '<%= PageLangs.Get("eform163_validate_NoTrademarkColorValue","商標顏色為必填！") %>',   
                NoLogoValue: '<%= PageLangs.Get("eform163_validate_NoTrademarkGraphicsValue","商標圖形為必填！") %>', 
                NoProductsValue: '<%= PageLangs.Get("eform163_validate_NoProductUsageValue","使用產品為必填！") %>',   
                ReNationValue: '<%= PageLangs.Get("eform163_validate_Repeate_CountryValue","國別不能重複！") %>',
                NoPicValue: '<%= PageLangs.Get("eform163_validate_NoImageTypeValue","請上傳圖片類型！") %>',
            };

        </script>
    </form>
</body>
</html>
