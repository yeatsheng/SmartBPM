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
        var formData = GetFormData<Form166Data>();
        var masterTable = "FRM166";
        var d1Table = "FRM166_D1";
        var srv = new FRM166Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform166_FormName", "專利核駁處理單");
        lblAttachTitle.InnerText = PageLangs.Get("eform166_NewCaseAppForm", "新案申請單");
        lblApplyEmpnoTitle.InnerText = PageLangs.Get("eform166_Applicant", "申請人");
        lblNationNameTitle.InnerText = PageLangs.Get("eform166_Country", "國別");
        lblNameTitle.InnerText = PageLangs.Get("eform166_Patentname", "專利名稱");
        lblInventorTitle.InnerText = PageLangs.Get("eform166_Inventor", "發明人");
        lblOwnerTitle.InnerText = PageLangs.Get("eform166_Owner", "所有權人");
        lblManualNameTitle.InnerText = PageLangs.Get("eform166_Patent_Specification", "專利說明書");
        lblApplyCaseNoTitle.InnerText = PageLangs.Get("eform166_ApplicationNumber", "申請案號");
        lblOfficalDocNameTitle.InnerText = PageLangs.Get("eform166_Official_opinion_letter", "官方意見書");
        lblAdminMemoTitle.InnerText = PageLangs.Get("eform166_Opinion", "意見");
        lblROCurrencyTitle.InnerText = PageLangs.Get("eform166_Defense_Option_Currency", "答辯選項幣別");
        lblPT_ROTitle.InnerText = PageLangs.Get("eform166_DefenseOptions", "答辯選項");
        lblAddFile.InnerText = PageLangs.Get("eform166_AddFile", "新增附件");

        atcApplyEmpno.XDataBindText = atcApplyEmpno.GetBPMBindingString(tableName: masterTable, colName: "PT_ApplyEmpName");
        atcApplyEmpno.XDataBindValue = atcApplyEmpno.GetBPMBindingString(tableName: masterTable, colName: "PT_ApplyEmpno");

        hidPT_OfficalDocFileID.XDataBind = hidPT_OfficalDocFileID.GetBPMBindingString(masterTable);
        hidPT_OfficalDocName.XDataBind = hidPT_OfficalDocName.GetBPMBindingString(masterTable);
        txtPT_AdminMemo.XDataBind = txtPT_AdminMemo.GetBPMBindingString(masterTable);
        ddlPT_ROCurrencyID.XDataBind = ddlPT_ROCurrencyID.GetBPMBindingString(masterTable);
        hidIPR_ID.XDataBind = hidIPR_ID.GetBPMBindingString(masterTable);
        hidAttachFRM165CoCode.XDataBind = hidAttachFRM165CoCode.GetBPMBindingString(masterTable);
        hidAttachFRM165.XDataBind = hidAttachFRM165.GetBPMBindingString(masterTable);
        hidPT_ROCurrency.XDataBind = hidPT_ROCurrency.GetBPMBindingString(masterTable);

        txtPT_ApplyCaseNo.XDataBind= txtPT_ApplyCaseNo.GetBPMBindingString(masterTable);
        hidFormUrl.XDataBind= hidFormUrl.GetBPMBindingString(masterTable);
        hidFormName.XDataBind= hidFormName.GetBPMBindingString(masterTable);
        tableD1.SetGridAttr(d1Table);

        hidPT_ROtotalcost.XDataBind = hidPT_ROtotalcost.GetBPMBindingString(d1Table);
        txtPT_ROofficialfee.XDataBind = txtPT_ROofficialfee.GetBPMBindingString(d1Table);
        txtPT_ROagentfee.XDataBind = txtPT_ROagentfee.GetBPMBindingString(d1Table);
        txtPT_ROofficefee.XDataBind = txtPT_ROofficefee.GetBPMBindingString(d1Table);
        txtPT_ROotherfee.XDataBind = txtPT_ROotherfee.GetBPMBindingString(d1Table);
        txtPT_ROother.XDataBind = txtPT_ROother.GetBPMBindingString(d1Table);

        hidPT_OfficalDocFileID.HiddenExpress = string.Format("javascript('FileUpdateShowId',{0})", hidPT_OfficalDocFileID.XDataBind);
        hidPT_OfficalDocName.HiddenExpress = string.Format("javascript('FileUpdateShowName',{0})", hidPT_OfficalDocName.XDataBind);
        hidFormUrl.HiddenExpress = string.Format("javascript('FormUrlShow',{0})", hidFormUrl.XDataBind);
        var CoCode = "";
        var FormInstID = "";
        var IPR_ID = "";
        if(formData != null && formData.FRM166.AttachFRM165CoCode!="")
        {
            CoCode = formData.FRM166.AttachFRM165CoCode;
        }
        else if (Request["CoCode"] != null)
        {
            CoCode = Request["CoCode"].ToString();
            hidAttachFRM165CoCode.Text = CoCode;
        }
        if(formData != null && formData.FRM166.AttachFRM165!="")
        {
            FormInstID = formData.FRM166.AttachFRM165;
        }
        else if (Request["FormInstID"] != null)
        {
            FormInstID = Request["FormInstID"].ToString();
            hidAttachFRM165.Text = FormInstID;
        }
        if(formData != null && formData.FRM166.IPR_ID!="")
        {
            IPR_ID = formData.FRM166.IPR_ID;
        }
        else if (Request["IPR_ID"] != null)
        {
            IPR_ID = Request["IPR_ID"].ToString();
            hidIPR_ID.Text = IPR_ID;
        }

        Bind(srv);
        var DB165 = srv.GetAttach(CoCode, FormInstID);
        if (DB165.Rows.Count > 0)
        {
            var row = DB165.Rows[0];
            hidFormUrl.Text = DB165.Rows[0]["FormUrl"].ToString();
            hidFormName.Text = DB165.Rows[0]["FormName"].ToString();

            lblNationName.Text = DB165.Rows[0]["NationName"].ToString();
            lblName.Text = DB165.Rows[0]["PT_Name"].ToString();
            lblInventor.Text = DB165.Rows[0]["PT_Inventor"].ToString();
            lblOwner.Text = DB165.Rows[0]["PT_Owner"].ToString();
            txtPT_ApplyCaseNo.Text = DB165.Rows[0]["ApplyCaseNo"].ToString();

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
                hidPatentName.Text = Patent165.Rows[0]["FileName"].ToString();
                //lblPatent.NavigateUrl = "/eForm/Common/getUploadFile.aspx?cocode=" + CoCode + "&Category=PT&IPR_ID=" + IPR_ID + "&FileType=PT_Manual";
                //lblPatent.Text = Patent165.Rows[0]["FileName"].ToString();
            }
            else
            {
                Patentdx1.Style["display"] = "block";
            }
        }
        var Opinion165 = srv.GetOpinion(CoCode, IPR_ID);
        if (Opinion165.Rows.Count > 0)
        {
            hidPT_OfficalDocFileID.Text = Opinion165.Rows[0]["PT_ManualFileID"].ToString();
            hidPT_OfficalDocName.Text= Opinion165.Rows[0]["FileName"].ToString();

        }

        var ROCurrency = srv.GetROCurrency();
        ddlPT_ROCurrencyID.Items.Add(new ListItem("", ""));
        for (int i = 0; i < ROCurrency.Rows.Count; i++)
        {
            string CurrencyName = "";
            switch(ROCurrency.Rows[i]["CurrencyName"].ToString())
            {
                case "新台幣":
                    CurrencyName=PageLangs.Get("eform166_TWD", "新台幣");
                    break;
                case "美金":
                    CurrencyName=PageLangs.Get("eform166_USD", "美金");
                    break;
                case "人民幣":
                    CurrencyName=PageLangs.Get("eform166_CNY", "人民幣");
                    break;
                case "歐元":
                    CurrencyName=PageLangs.Get("eform166_EUR", "歐元");
                    break;
                case "日圓":
                    CurrencyName=PageLangs.Get("eform166_JPY", "日圓");
                    break;
                case "韓圜":
                    CurrencyName=PageLangs.Get("eform166_KRW", "韓圜");
                    break;
                case "新加坡幣":
                    CurrencyName=PageLangs.Get("eform166_SGD", "新加坡幣");
                    break;
                default:
                    break;
            }
            ListItem listitem = new ListItem(CurrencyName, ROCurrency.Rows[i]["SID"].ToString());
            ddlPT_ROCurrencyID.Items.Add(listitem);
        }
        txt2PT_ROtotalcost.XDataBind = txt2PT_ROtotalcost.GetBPMBindingString(d1Table);
        hid2PT_ROofficialfee.XDataBind = hid2PT_ROofficialfee.GetBPMBindingString(d1Table);
        hid2PT_ROagentfee.XDataBind = hid2PT_ROagentfee.GetBPMBindingString(d1Table);
        hid2PT_ROofficefee.XDataBind = hid2PT_ROofficefee.GetBPMBindingString(d1Table);
        hid2PT_ROotherfee.XDataBind = hid2PT_ROotherfee.GetBPMBindingString(d1Table);
        hidPT_ROCurrency.Express = string.Format("javascript('PT_ROCurrencyChange',{0})", ddlPT_ROCurrencyID.XDataBind);
        hid2PT_ROofficialfee.Express = string.Format("javascript('txtcaltotalcost',{0})", txtPT_ROofficialfee.XDataBind);
        hid2PT_ROagentfee.Express = string.Format("javascript('txtcaltotalcost',{0})", txtPT_ROagentfee.XDataBind);
        hid2PT_ROofficefee.Express = string.Format("javascript('txtcaltotalcost',{0})", txtPT_ROofficefee.XDataBind);
        hid2PT_ROotherfee.Express = string.Format("javascript('txtcaltotalcost',{0})", txtPT_ROotherfee.XDataBind);
    }
    /// <summary>
    /// 資料繫結
    /// </summary>
    private void Bind(FRM166Service srv)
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
    <script src="../../scripts/eForm/eform166.js?20240703001"></script>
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

                                    <label id="lblAttachTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <a id="lblAttach" runat="server" target="_blank"/>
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

                                    <label id="lblManualNameTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">                                  
                                     <div id="Patentdx1"  runat="server" style="display:none" >
                                    <uc3:ucFileDownload ID="ucFileDownload" runat="server"></uc3:ucFileDownload>
                                        </div>
                                    <div id="Patentdx2"  runat="server" style="display:none" >
                                    <a ID="lblPatent" runat="server" Target="_blank" href="#"></a>
                                        </div>

                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <label id="lblApplyCaseNoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XTextBox ID="txtPT_ApplyCaseNo" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100"></aspxform:XTextBox>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <label id="lblOfficalDocNameTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                  <div class="yz-xform-field-cnt yz-xform-attachments-cnt yz-xform-attachments-bahavior-normal" filetypes="*.*" maximumfilesize="15MB" style="width: 100%;" xform_eletype_index="55" xform_xele_index="55">
                                            <div class="yz-xform-field-wrap">
                                                <input type="text" class="yz-xform-field-attachments-input" style="display: none;"><div class="yz-xform-field-attachments-items">                                            
                                                            <div id="FileMain" class="yz-xform-field-attachments-item yz-xform-field-attachments-item-newadded yz-xform-field-attachments-item-lastitem" style="background-position: 14117px 0px;display: none;">
                                                                <a id="FileLink" class="link" style="background-image: url(../../../../YZSoft/attachment/ext/txt.png)">
                                                                    <span class="flag"></span></a>
                                                            </div>               
                                                </div>
                                            </div>
                                        </div>                                
                                   
		                                    <input type="text" class="yz-xform-field-attachments-input" style="display:none;"><div class="yz-xform-field-attachments-items" id="ext-element-41" style="margin-left:5px;">
			                                    <div class="yz-xform-field-attachments-opt-cnt yz-xform-field-notprint" id="ext-element-42"><div class="yz-xform-field-attachments-opt-action yz-xform-field-attachments-opt-add yz-xform-field-attachments-opt-add-attached"><div class="yz-xform-field-attachments-opt-action-text"><label id="lblAddFile" runat="server" /></div><div role="presentation" style="z-index: 99;position: absolute;top: 0;left: 0;width: 100%;height: 100%;background-color:transparent;overflow:hidden;cursor:pointer;" id="ext-element-43"><input type="file" multiple="" class="yz-input-html5-fileupload" id="fileUpload" onchange="updateFileDisplay()"></div></div></div>
		                                    </div>

                                     
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <label id="lblAdminMemoTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <aspxform:XTextBox ID="txtPT_AdminMemo" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine" Rows="3"></aspxform:XTextBox>
                                </td>
                            </tr>
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <label id="lblROCurrencyTitle" runat="server" />
                                </td>
                                <td class="col-10 TBborder text-left align-middle">
                                    <div class="col-3 text-left">
                                        <aspxform:XDropDownList ID="ddlPT_ROCurrencyID" runat="server">
                                        </aspxform:XDropDownList>
                                    </div>
                                    <aspxform:XTextBox ID="hidPT_ROCurrency" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>

                                </td>
                            </tr>
                            <!------------明細UI---------------------->
                            <tr class="bg-white text-center">
                                <td class="table-secondary TBborder text-center align-middle col-2">
                                    <span class="font-red">*</span>
                                    <label id="lblPT_ROTitle" runat="server" />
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
                                                    <label name="lblPT_RONOTitle"></label>
                                                </td>
                                                <td class="col-6 bg-min-gray text-left align-middle" style="padding: 0px;">
                                                    <table>
                                                        <tbody>
                                                            <tr class="bg-white text-center">


                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <label name="lblPT_ROtotalcostTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txt2PT_ROtotalcost" name="ROtotalcost" runat="server" TextAlign="Center" ReadOnly="true"  CssClass="MB5"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                     <aspxform:XTextBox ID="hidPT_ROtotalcost" name="PT_ROtotalcost" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <span class="font-red">*</span>
                                                                    <label name="lblPT_ROofficialfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txtPT_ROofficialfee" name="PT_ROofficialfee" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  CssClass="MB5"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hid2PT_ROofficialfee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <span class="font-red">*</span>
                                                                    <label name="lblPT_ROagentfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txtPT_ROagentfee" name="PT_ROagentfee" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  CssClass="MB5"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hid2PT_ROagentfee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <span class="font-red">*</span>
                                                                    <label name="lblPT_ROofficefeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txtPT_ROofficefee" name="PT_ROofficefee" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  CssClass="MB5"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hid2PT_ROofficefee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <span class="font-red">*</span>
                                                                    <label name="lblPT_ROotherfeeTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <label name="about"></label>
                                                                    <aspxform:XTextBox ID="txtPT_ROotherfee" name="PT_ROotherfee" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  CssClass="MB5"></aspxform:XTextBox>
                                                                    <label name="dollar"></label>
                                                                    <aspxform:XTextBox ID="hid2PT_ROotherfee" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                                                                </td>
                                                            </tr>
                                                            <tr class="bg-white text-center">

                                                                <td class="col-5 bg-min-gray text-left align-middle">
                                                                    <span class="font-red">*</span>
                                                                    <label name="lblPT_ROotherTitle"></label>
                                                                </td>
                                                                <td class="col-3 text-left align-middle">
                                                                    <aspxform:XTextBox ID="txtPT_ROother" runat="server" BorderColor="#DCDCDC" BorderWidth="1" CssClass="w-100" TextMode="MultiLine" ROW="2"  MaxLength="100"></aspxform:XTextBox>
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

                        </table>


                    </div>
                    <aspxform:XTextBox ID="hidPatentName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidPT_OfficalDocName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidPT_OfficalDocFileID" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidIPR_ID" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidAttachFRM165CoCode" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                    <aspxform:XTextBox ID="hidAttachFRM165" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidFormUrl" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                     <aspxform:XTextBox ID="hidFormName" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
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
                RONO1Value: '<%= PageLangs.Get("eform166_ReplyOption1","放棄答辯，本申請案結案") %>',
                RONO2Value: '<%= PageLangs.Get("eform166_ReplyOption2","同意答辯") %>',
                RONO3Value: '<%= PageLangs.Get("eform166_ReplyOption3","由事務所提供進一步意見") %>',
                ROtotalcostValue: '<%= PageLangs.Get("eform166_TotalCost","總費用") %>',
                AboutValue: '<%= PageLangs.Get("eform166_About","約") %>',
                DollarValue: '<%= PageLangs.Get("eform166_Dollar","元") %>',
                ROofficialfeeValue: '<%= PageLangs.Get("eform166_Officialfee","依事務所日後所寄帳單及憑證為準，含官方規費") %>',
                ROagentfeeValue: '<%= PageLangs.Get("eform166_Agentfee","代理人費用") %>',
                ROofficefeeValue: '<%= PageLangs.Get("eform166_Officefee","事務所費用") %>',
                ROotherfeeValue: '<%= PageLangs.Get("eform166_Otherfee","其他費用") %>',
                ROotherValue: '<%= PageLangs.Get("eform166_Other","其他說明") %>',
                NoApplyEmpnoValue: '<%= PageLangs.Get("eform166_validate_NoApplyEmpnoValue","申請人為必填！") %>',
                NoApplyCaseNoValue: '<%= PageLangs.Get("eform166_validate_NoApplyCaseNoValue","申請案號為必填！") %>',
                NoOfficalDocNameValue: '<%= PageLangs.Get("eform166_validate_NoOfficalDocNameValue","官方意見書為必填！") %>',
                NoAdminMemoValue: '<%= PageLangs.Get("eform166_validate_NoAdminMemoValue","意見為必填！") %>',
                NoROCurrencyIDValue: '<%= PageLangs.Get("eform166_validate_NoROCurrencyIDValue","答辯選項幣別為必填！") %>',
                NoROofficialfeeValue: '<%= PageLangs.Get("eform166_validate_NoROofficialfeeValue","含官方規費為必填！") %>',
                NoROagentfeeValue: '<%= PageLangs.Get("eform166_validate_NoROagentfeeValue","代理人費用為必填！") %>',
                NoROofficefeeValue: '<%= PageLangs.Get("eform166_validate_NoROofficefeeValue","事務所費用為必填！") %>',
                NoROotherfeeValue: '<%= PageLangs.Get("eform166_validate_NoROotherfeeValue","其他費用為必填！") %>',
                NoROotherValue: '<%= PageLangs.Get("eform166_validate_NoROotherValue","其他說明為必填！") %>',
                MathValue: '<%= PageLangs.Get("eform166_validate_MathValue","需為數字！") %>',
                OverFlowValue: '<%= PageLangs.Get("eform166_validate_OverFlowValue","費用不符合！") %>',
                
            };
        </script>
    </form>
</body>
</html>
