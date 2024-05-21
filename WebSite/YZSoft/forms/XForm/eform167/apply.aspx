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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFileDownload.ascx" TagName="ucFileDownload" TagPrefix="uc3" %>
<script runat="server">

    public string DB165ApplyEmpno { get; set; }
    public string DB165ApplyEmpname { get; set; }

    protected void Page_Load(object sender, EventArgs e)
    {
        var formData = GetFormData<Form167Data>();
        var masterTable = "FRM167";
        var d1Table = "FRM167_D1";
        var srv = new FRM167Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform167_FormName", "專利維護用印單");
        lblPrintTypeTitle.InnerText = PageLangs.Get("eform167_TypePrinting", "用印種類");
        lblPrintType.Text = PageLangs.Get("eform167_LoginSeal", "登錄印鑑");
        lblApplyCaseNoTitle.InnerText = PageLangs.Get("eform167_ApplicationNumber", "申請案號");
        lblApplyEmpnoTitle.InnerText = PageLangs.Get("eform167_Applicant", "申請人");
        lblNationNameTitle.InnerText = PageLangs.Get("eform167_Country", "國別");
        lblNameTitle.InnerText = PageLangs.Get("eform167_Patentname", "專利名稱");
        lblInventorTitle.InnerText = PageLangs.Get("eform167_Inventor", "發明人");
        lblOwnerTitle.InnerText = PageLangs.Get("eform167_Owner", "所有權人");
        lblMaintenYearTitle.InnerText = PageLangs.Get("eform167_MaintenYear", "維護年度");
        lblManualNameTitle.InnerText = PageLangs.Get("eform167_Patent_Specification", "專利說明書");
        lblRegisterNoTitle.InnerText = PageLangs.Get("eform167_RegisterNo", "註冊案號");
        lblMemoTitle.InnerText = PageLangs.Get("eform167_Opinion", "意見");
        lblReplyCurrencyTitle.InnerText = PageLangs.Get("eform167_Mainten_Option_Currency", "維護選項幣別");
        lblPT_ReplyTitle.InnerText = PageLangs.Get("eform167_MaintenOptions", "維護選項");

        atcApplyEmpno.XDataBindText = atcApplyEmpno.GetBPMBindingString(tableName: masterTable, colName: "PT_ApplyEmpName");
        atcApplyEmpno.XDataBindValue = atcApplyEmpno.GetBPMBindingString(tableName: masterTable, colName: "PT_ApplyEmpno");

        txtPT_Memo.XDataBind = txtPT_Memo.GetBPMBindingString(masterTable);
        txtPT_ApplyCaseNo.XDataBind = txtPT_ApplyCaseNo.GetBPMBindingString(masterTable);
        ddlPT_ReplyCurrencyID.XDataBind = ddlPT_ReplyCurrencyID.GetBPMBindingString(masterTable);
        txtPT_RegisterNo.XDataBind = txtPT_RegisterNo.GetBPMBindingString(masterTable);
        lblPT_MaintainYear.XDataBind = lblPT_MaintainYear.GetBPMBindingString(masterTable);
        hidIPR_ID.XDataBind = hidIPR_ID.GetBPMBindingString(masterTable);
        hidAttachFRM165CoCode.XDataBind = hidAttachFRM165CoCode.GetBPMBindingString(masterTable);
        hidAttachFRM165.XDataBind = hidAttachFRM165.GetBPMBindingString(masterTable);
        hidPT_ReplyCurrency.XDataBind = hidPT_ReplyCurrency.GetBPMBindingString(masterTable);


        tableD1.SetGridAttr(d1Table);
        hidPT_Replytotalcost.XDataBind = hidPT_Replytotalcost.GetBPMBindingString(d1Table);
        txtPT_Replyofficialfee.XDataBind = txtPT_Replyofficialfee.GetBPMBindingString(d1Table);
        txtPT_Replyagentfee.XDataBind = txtPT_Replyagentfee.GetBPMBindingString(d1Table);
        txtPT_Replyofficefee.XDataBind = txtPT_Replyofficefee.GetBPMBindingString(d1Table);
        txtPT_Replyotherfee.XDataBind = txtPT_Replyotherfee.GetBPMBindingString(d1Table);
        txtPT_Replyother.XDataBind = txtPT_Replyother.GetBPMBindingString(d1Table);
        var CoCode = "";
        var FormInstID = "";
        var IPR_ID = "";
        if(formData != null && formData.FRM167.AttachFRM165CoCode!="")
        {
            CoCode = formData.FRM167.AttachFRM165CoCode;
        }
        else if (Request["CoCode"] != null)
        {
            CoCode = Request["CoCode"].ToString();
            hidAttachFRM165CoCode.Text = CoCode;
        }
        if(formData != null && formData.FRM167.AttachFRM165!="")
        {
            FormInstID = formData.FRM167.AttachFRM165;
        }
        else if (Request["FormInstID"] != null)
        {
            FormInstID = Request["FormInstID"].ToString();
            hidAttachFRM165.Text = FormInstID;
        }

        if(formData != null && formData.FRM167.IPR_ID!="")
        {
            IPR_ID = formData.FRM167.IPR_ID;
        }
        else if (Request["IPR_ID"] != null)
        {
            IPR_ID = Request["IPR_ID"].ToString();
            hidIPR_ID.Text = IPR_ID;
        }
        Bind(srv);
        var DB165  = srv.GetAttach(CoCode, FormInstID);
        if (DB165 .Rows.Count > 0)
        {
            var row = DB165 .Rows[0];

            lblNationName.Text = DB165 .Rows[0]["NationName"].ToString();
            lblName.Text = DB165 .Rows[0]["PT_Name"].ToString();
            lblInventor.Text = DB165 .Rows[0]["PT_Inventor"].ToString();
            lblOwner.Text = DB165 .Rows[0]["PT_Owner"].ToString();
            txtPT_ApplyCaseNo.Text = DB165 .Rows[0]["ApplyCaseNo"].ToString();
            txtPT_RegisterNo.Text = DB165 .Rows[0]["RegisterNo"].ToString();
            lblPT_MaintainYear.Text = DB165 .Rows[0]["PT_MaintainYear"].ToString();

             DB165ApplyEmpno = Convert.ToString(row["ApplyEmpNo"]);
            DB165ApplyEmpname = Convert.ToString(row["ApplyEmpName"]);


        }
         var Patent165 = srv.GetPatent(CoCode, IPR_ID);
        if (Patent165.Rows.Count > 0)
        {
            ucFileDownload.Fileid= Patent165.Rows[0]["PT_ManualFileID"].ToString();
            if(ucFileDownload.Fileid=="")
            {
                Patentdx2.Style["display"] = "block";
                lblPatent.NavigateUrl = "/eForm/Common/getUploadFile.aspx?cocode=" + CoCode + "&Category=PT&IPR_ID=" + IPR_ID + "&FileType=PT_Manual";
                lblPatent.Text = Patent165.Rows[0]["FileName"].ToString();
            }
            else
            {
                Patentdx1.Style["display"] = "block";
            }
        }

        var ROCurrency = srv.GetROCurrency();
        ddlPT_ReplyCurrencyID.Items.Add(new ListItem("", ""));
        for (int i = 0; i < ROCurrency.Rows.Count; i++)
        {
            string CurrencyName = "";
            switch(ROCurrency.Rows[i]["CurrencyName"].ToString())
            {
                case "新台幣":
                    CurrencyName=PageLangs.Get("eform167_TWD", "新台幣");
                    break;
                case "美金":
                    CurrencyName=PageLangs.Get("eform167_USD", "美金");
                    break;
                case "人民幣":
                    CurrencyName=PageLangs.Get("eform167_CNY", "人民幣");
                    break;
                case "歐元":
                    CurrencyName=PageLangs.Get("eform167_EUR", "歐元");
                    break;
                case "日圓":
                    CurrencyName=PageLangs.Get("eform167_JPY", "日圓");
                    break;
                case "韓圜":
                    CurrencyName=PageLangs.Get("eform167_KRW", "韓圜");
                    break;
                case "新加坡幣":
                    CurrencyName=PageLangs.Get("eform167_SGD", "新加坡幣");
                    break;
                default:
                    break;
            }
            ListItem listitem = new ListItem(CurrencyName, ROCurrency.Rows[i]["SID"].ToString());
            ddlPT_ReplyCurrencyID.Items.Add(listitem);
        }
        txt2PT_Replytotalcost.XDataBind = txt2PT_Replytotalcost.GetBPMBindingString(d1Table);
        hid2PT_Replyofficialfee.XDataBind = hid2PT_Replyofficialfee.GetBPMBindingString(d1Table);
        hid2PT_Replyagentfee.XDataBind = hid2PT_Replyagentfee.GetBPMBindingString(d1Table);
        hid2PT_Replyofficefee.XDataBind = hid2PT_Replyofficefee.GetBPMBindingString(d1Table);
        hid2PT_Replyotherfee.XDataBind = hid2PT_Replyotherfee.GetBPMBindingString(d1Table);
        hidPT_ReplyCurrency.Express = string.Format("javascript('PT_ReplyCurrencyChange',{0})", ddlPT_ReplyCurrencyID.XDataBind);
        hid2PT_Replyofficialfee.Express = string.Format("javascript('txtcaltotalcost',{0})", txtPT_Replyofficialfee.XDataBind);
        hid2PT_Replyagentfee.Express = string.Format("javascript('txtcaltotalcost',{0})", txtPT_Replyagentfee.XDataBind);
        hid2PT_Replyofficefee.Express = string.Format("javascript('txtcaltotalcost',{0})", txtPT_Replyofficefee.XDataBind);
        hid2PT_Replyotherfee.Express = string.Format("javascript('txtcaltotalcost',{0})", txtPT_Replyotherfee.XDataBind);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM167Service srv)
    {
        atcApplyEmpno.DataSource = srv.GetApplyEmpno();
        atcApplyEmpno.DataBind();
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
    <script src="../../scripts/eForm/eform167.js?20240521"></script>
    <script src="../../scripts/numeral.min.js"></script>

</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <div class="mt-4">

                        <table class="table table-bordered ">
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblPrintTypeTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lblPrintType" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                           <tr class="bg-white text-center">
                                 <td class="table-secondary TBborder text-center align-middle col-2">
                                     <span class="font-red">*</span>
                                     <label id="lblApplyCaseNoTitle" runat="server" />
                                 </td>
                                 <td class="col-10 TBborder text-left align-middle">
                                     <aspxform:XTextBox ID="txtPT_ApplyCaseNo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                     <%-- <aspxform:XLabel ID="lblPT_ApplyCaseNo" runat="server"></aspxform:XLabel>--%>
                                 </td>
                             </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <label id="lblApplyEmpnoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <div class="col-3 text-left" style="padding-top:5px">
                                        <cc1:AutoComplete ID="atcApplyEmpno" runat="server" ValueField="empno" TextField="empnamec" SearchField="empno,empnamec">
                                            <Columns>
                                                <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="中文姓名" Width="100px" />
                                            </Columns>
                                        </cc1:AutoComplete>
                                    </div>

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblNationNameTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lblNationName" runat="server"></aspxform:XLabel>  
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblNameTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lblName" runat="server"></aspxform:XLabel> 

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblInventorTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lblInventor" runat="server"></aspxform:XLabel> 

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblOwnerTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                   <aspxform:XLabel ID="lblOwner" runat="server"></aspxform:XLabel> 
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblMaintenYearTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XLabel ID="lblPT_MaintainYear" runat="server"></aspxform:XLabel>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">

                                    <label id="lblManualNameTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                     <div id="Patentdx1"  runat="server" style="display:none" >
                                    <uc3:ucFileDownload ID="ucFileDownload" runat="server"></uc3:ucFileDownload>
                                        </div>
                                    <div id="Patentdx2"  runat="server" style="display:none" >
                                    <aspxform:XHyperLink ID="lblPatent" runat="server" href="" Target="_blank"></aspxform:XHyperLink>
                                        </div>

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <label id="lblRegisterNoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                     <aspxform:XTextBox ID="txtPT_RegisterNo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                                    <%--<aspxform:XLabel ID="lblPT_RegisterNo" runat="server"></aspxform:XLabel>--%>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <label id="lblReplyCurrencyTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <div class="col-3 text-left">
                                        <aspxform:XDropDownList ID="ddlPT_ReplyCurrencyID" runat="server">
                                        </aspxform:XDropDownList>
                                    </div>
                                    <aspxform:XTextBox ID="hidPT_ReplyCurrency" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>

                                </td>
                            </tr>
                            <!------------明細UI---------------------->
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <label id="lblPT_ReplyTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left">
                                    <table id="tableD1" runat="server" class="table table-bordered">
                                        <thead>
                                            <tr class="text-center table-secondary d-none">

                                                <td class="TBborder align-middle col-4">
                                                    <aspxform:XLabel ID="lblDescName" runat="server"></aspxform:XLabel>
                                                </td>
                                                <td class="TBborder align-middle col-8">
                                                    <aspxform:XLabel ID="lblType" runat="server"></aspxform:XLabel>
                                                </td>


                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr class="bg-white text-center">

                                                <td class="text-center align-middle col-2 bg-LYellow">
                                                    <label name="lblPT_ReplyNOTitle"></label>
                                                </td>
                                                <td class="col-6 bg-min-gray text-left align-middle" style="padding: 0px;">
                                                    <table>
                                                        <tbody>
                                                            <tr class="bg-white text-center">


                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ReplytotalcostTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2PT_Replytotalcost" name="Replytotalcost" runat="server" TextAlign="Center" ReadOnly="true"  CssClass="MB5"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                     <aspxform:XTextBox ID="hidPT_Replytotalcost" name="PT_Replytotalcost" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <span class="font-red">*</span>
                                                                    <label name="lblPT_ReplyofficialfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txtPT_Replyofficialfee" name="PT_Replyofficialfee" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  CssClass="MB5"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hid2PT_Replyofficialfee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <span class="font-red">*</span>
                                                                    <label name="lblPT_ReplyagentfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txtPT_Replyagentfee" name="PT_Replyagentfee" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  CssClass="MB5"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hid2PT_Replyagentfee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <span class="font-red">*</span>
                                                                    <label name="lblPT_ReplyofficefeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txtPT_Replyofficefee" name="PT_Replyofficefee" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  CssClass="MB5"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hid2PT_Replyofficefee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <span class="font-red">*</span>
                                                                    <label name="lblPT_ReplyotherfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txtPT_Replyotherfee" name="PT_Replyotherfee" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  CssClass="MB5"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hid2PT_Replyotherfee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <span class="font-red">*</span>
                                                                    <label name="lblPT_ReplyotherTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <aspxform:XTextBox ID="txtPT_Replyother" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine" ROW="2"  MaxLength="100"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                        </tbody>
                                                    </table>

                                                </td>

                                            </tr>


                                        </tbody>
                                    </table>

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                      <span class="font-red">*</span>
                                    <label id="lblMemoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XTextBox ID="txtPT_Memo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="6"></aspxform:XTextBox>
                                </td>
                            </tr>
                        </table>


                    </div>


                    <aspxform:XTextBox ID="hidIPR_ID" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidAttachFRM165CoCode" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidAttachFRM165" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>


                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" IsShowUploader="true" IsShowUploadTime="true"></uc3:uceFormFileUpload>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server"></uc3:loading>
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
                if (TOPCO.getUrlParams().IPR_ID !== undefined) TOPCO.setAutoComplete('atcApplyEmpno', '<%= DB165ApplyEmpname %>', '<%= DB165ApplyEmpno %>');
                ApplyShowUI();
                TOPCO.lockRejectForm();
            });
            validateMsg = {
                ReplyNO1Value: '<%= PageLangs.Get("eform167_ReplyOption1","放棄維護") %>',
                ReplyNO2Value: '<%= PageLangs.Get("eform167_ReplyOption2","同意維護") %>',

                ReplytotalcostValue: '<%= PageLangs.Get("eform167_TotalCost","總費用") %>',
                AboutValue: '<%= PageLangs.Get("eform167_About","約") %>',
                DollarValue: '<%= PageLangs.Get("eform167_Dollar","元") %>',
                ReplyofficialfeeValue: '<%= PageLangs.Get("eform167_Officialfee","依事務所日後所寄帳單及憑證為準，含官方規費") %>',
                ReplyagentfeeValue: '<%= PageLangs.Get("eform167_Agentfee","代理人費用") %>',
                ReplyofficefeeValue: '<%= PageLangs.Get("eform167_Officefee","事務所費用") %>',
                ReplyotherfeeValue: '<%= PageLangs.Get("eform167_Otherfee","其他費用") %>',
                ReplyotherValue: '<%= PageLangs.Get("eform167_Other","其他說明") %>',
                NoApplyCaseNoValue: '<%= PageLangs.Get("eform167_validate_NoApplyCaseNoValue","申請案號為必填！") %>',
                NoRegisterNoValue: '<%= PageLangs.Get("eform167_validate_NoRegisterNoValue","註冊案號為必填！") %>',
                NoApplyEmpnoValue: '<%= PageLangs.Get("eform167_validate_NoApplyEmpnoValue","申請人為必填！") %>',
                NoAdminMemoValue: '<%= PageLangs.Get("eform167_validate_NoAdminMemoValue","意見為必填！") %>',
                NoReplyCurrencyIDValue: '<%= PageLangs.Get("eform167_validate_NoReplyCurrencyIDValue","維護選項幣別為必填！") %>',
                NoReplyofficialfeeValue: '<%= PageLangs.Get("eform167_validate_NoReplyofficialfeeValue","含官方規費為必填！") %>',
                NoReplyagentfeeValue: '<%= PageLangs.Get("eform167_validate_NoReplyagentfeeValue","代理人費用為必填！") %>',
                NoReplyofficefeeValue: '<%= PageLangs.Get("eform167_validate_NoReplyofficefeeValue","事務所費用為必填！") %>',
                NoReplyotherfeeValue: '<%= PageLangs.Get("eform167_validate_NoReplyotherfeeValue","其他費用為必填！") %>',
                NoReplyotherValue: '<%= PageLangs.Get("eform167_validate_NoReplyotherValue","其他說明為必填！") %>',
                MathValue: '<%= PageLangs.Get("eform167_validate_MathValue","需為數字！") %>',
                OverFlowValue: '<%= PageLangs.Get("eform167_validate_OverFlowValue","費用不符合！") %>',
                
            };
        </script>
    </form>
</body>
</html>
