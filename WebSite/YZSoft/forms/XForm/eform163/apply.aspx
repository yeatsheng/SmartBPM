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
        var masterTable = "FRM163";
        var d1Table = "FRM163_D1";
        var srv = new FRM163Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform163_FormName", "商標新案申請單");
        lblTopicTitle.InnerText=PageLangs.Get("eform163_date", "主旨");
        lblContextTitle.InnerText=PageLangs.Get("eform163_date", "說明");
        btnAdd.InnerText = PageLangs.Get("eform163_Add_new_items", "新增申請");
        btnDel.InnerText=PageLangs.Get("eform163_D1DelItem", "刪除");

        txtTopic.XDataBind = txtTopic.GetBPMBindingString(masterTable);
        txtContext.XDataBind = txtContext.GetBPMBindingString(masterTable);
        //tableD1.SetGridAttr(d1Table);
        //attTM_LogoFileID.XDataBind = attTM_LogoFileID.GetBPMBindingString(d1Table);
        //hidTM_LogoName.XDataBind = hidTM_LogoName.GetBPMBindingString(d1Table);
        var Nation = srv.GetNation();
        ddlTM_Nation.Items.Add(new ListItem("", ""));
        foreach(var item in Nation)
        {
            ListItem listitem = new ListItem(item.NationName, item.SID);
            //listitem.Attributes.Add("titlekey", item.TitleKey);
            //listitem.Attributes.Add("bproleid", item.BpRoleID);
            ddlTM_Nation.Items.Add(listitem);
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
     <script src="../../scripts/eForm/eform163.js?2023112322"></script>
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


                    <table id="tableD1" runat="server" class="table table-bordered mt-4">
                        <tbody>
                            <tr>
                                <td class="text-center align-middle col-1 bg-LYellow" rowspan="5">
                                    <div>
                                        <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo>
                                    </div>
                                </td>
                                <td class="col-2 bg-min-gray align-middle">
                                    <span class="font-red">*</span>
                                    <label name="lblTM_NationTitle" runat="server"/>
                                </td>
                                <td class="TBborder align-middle text-left ">
                                    <aspxform:XDropDownList ID="ddlTM_Nation" runat="server" CssClass="w-25"/>
                                   

                                </td>
                                <td name="DelD1Item" class="col-1 align-middle" rowspan="5">
                                   <button id="btnDel" runat="server" type="button" class="btn btn-danger" onclick="delD1Row(this);"></button>
                                </td>

                            </tr>
                            <tr>
                                <td class="col-2 bg-min-gray align-middle">
                                    <span class="font-red">*</span>
                                    <label name="lblTM_NameTitle" runat="server"/>
                                </td>
                                <td class="TBborder align-middle">

                                    <aspxform:XTextBox ID="XTex2222tBox1" CssClass="w-100" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />

                                </td>
                            </tr>
                            <tr>
                                <td class="col-2 bg-min-gray align-middle">
                                    <span class="font-red">*</span>
                                    <label name="lblTM_ColorTitle" runat="server"/>
                                </td>
                                <td class="TBborder text-left align-middle">

                                    <aspxform:XTextBox ID="XTextBox2" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />

                                </td>
                            </tr>
                            <tr>
                                <td class="col-2 bg-min-gray align-middle">
                                    <span class="font-red">*</span>
                                    <label name="lblTM_LogoTitle" runat="server"/>
                                </td>
                                <td class="TBborder">

                                    <aspxform:XAttachments ID="attTM_LogoFileID" runat="server" Width="100%"></aspxform:XAttachments>
                                    <aspxform:XTextBox ID="hidTM_LogoName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>


                                </td>
                            </tr>
                            <tr>
                                <td class="col-2 bg-min-gray align-middle">
                                    <span class="font-red">*</span>
                                    <label name="lblTM_ProductsTitle" runat="server"/>
                                </td>
                                <td class="TBborder">

                                    <aspxform:XTextBox ID="XTextBox4" CssClass="w-100" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Rows="6" TextMode="MultiLine" />

                                </td>
                            </tr>
                        </tbody>
                        <tfoot>
                                <tr class="bg-white text-center ">
                                    <td id="AddD1Item" class="tg-0pky TBLastborder" colspan="4">
                                        <button id="btnAdd" runat="server" type="button" class="btn btn-secondary" onclick="addD1Row()"></button>
                                    </td>
                                </tr>

                            </tfoot>

                    </table>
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
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
		}
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApplyShowUI();
        });
            validateMsg = {
                
            NationValue: '<%= PageLangs.Get("eform163_Agentfee","國別") %>',
            NameValue: '<%= PageLangs.Get("eform163_Officefee","商標名稱") %>',
            ColorValue: '<%= PageLangs.Get("eform163_Otherfee","商標顏色") %>',
            LogoValue: '<%= PageLangs.Get("eform163_Other","商標圖形") %>',
            ProductsValue: '<%= PageLangs.Get("eform163_Other","使用產品") %>',

            };

        </script>
    </form>
</body>
</html>
