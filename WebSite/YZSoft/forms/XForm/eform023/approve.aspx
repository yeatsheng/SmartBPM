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

    //private string cocode;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM023";
        var srv = new FRM023Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform023_FormName", "印章制廢申請表");
        var bpStation = GetBPstation();
        hidBpStation.Value = GetBPstation();
        var hidCocode = LoginUser.CoCode;

        var formData = GetFormData<Form023Data>();
        //var OldSealUsageVal = formData.FRM023.OldSealUsage;
        //if (OldSealUsageVal == "1") { 
        //lblOldSealTypeName.Visible = true;
        //}


        lblApplySealName.XDataBind = lblApplySealName.GetBPMBindingString(masterTable);
        lblApplyScriptName.XDataBind = lblApplyScriptName.GetBPMBindingString(masterTable);
        hidApplyScript.XDataBind = hidApplyScript.GetBPMBindingString(masterTable);
        lblKeeperName.XDataBind = lblKeeperName.GetBPMBindingString(masterTable);
        lblSealDepartmentName.XDataBind = lblSealDepartmentName.GetBPMBindingString(masterTable);

        lblOldKeeper.XDataBind = lblOldKeeper.GetBPMBindingString(masterTable);
        lblOldSealUsageName.XDataBind = lblOldSealUsageName.GetBPMBindingString(masterTable);
        hidOldSealUsage.XDataBind = hidOldSealUsage.GetBPMBindingString(masterTable);

        lblOldSealTypeName.XDataBind = lblOldSealTypeName.GetBPMBindingString(masterTable);
        //hidOldSealUsage.XDataBind = hidOldSealUsage.GetBPMBindingString(masterTable);



        uctDescription.XDataBind = uctDescription.GetBPMBindingString(masterTable);
        uctApplyReason.XDataBind = uctApplyReason.GetBPMBindingString(masterTable);
        uctSealContent.XDataBind = uctSealContent.GetBPMBindingString(masterTable);
        uctDescription.XDataBind = uctDescription.GetBPMBindingString(masterTable);

        lblOldAsno_Ex.XDataBind = lblOldAsno_Ex.GetBPMBindingString(masterTable);
        lblOldAsDesc_Ex.XDataBind = lblOldAsDesc_Ex.GetBPMBindingString(masterTable);
        lblOldMemo_Ex.XDataBind = lblOldMemo_Ex.GetBPMBindingString(masterTable);
        lblOldKeepUser_Ex.XDataBind = lblOldKeepUser_Ex.GetBPMBindingString(masterTable);
        lblOldErpEmpno_Ex.XDataBind = lblOldErpEmpno_Ex.GetBPMBindingString(masterTable);

        txtNewASNO.XDataBind = txtNewASNO.GetBPMBindingString(masterTable);
        rblAsstatus.XDataBind = rblAsstatus.GetBPMBindingString(masterTable);
        dtpOldSealTakeDate.XDataBind = dtpOldSealTakeDate.GetBPMBindingString(masterTable);
        if (Request["did"] != null)//草稿
        {


        }

        hidApplyScript.HiddenExpress = string.Format("javascript('hidApplyScriptValueChange',{0})", hidApplyScript.XDataBind);
        //hidOldSealUsageName.HiddenExpress = string.Format("javascript('OldSealUsageValueChange',{0})", ddlOldSealUsage.XDataBind);
        //hidOldSealTypeName.HiddenExpress = string.Format("javascript('ddlOldSealTypeValueChange',{0})", ddlOldSealType.XDataBind);
        //hidSealDepartmentName.HiddenExpress = string.Format("javascript('SealDepartmentValueChange',{0})", ddlSealDepartment.XDataBind);//承辦刻印單位

        //if (LoginUser.CoCode == "Z" || LoginUser.CoCode =="T")
        //{
        //    hidApplySealName.HiddenExpress = string.Format("javascript('ApplySealFORTZValueChange',{0})", ddlApplySealType.XDataBind);
        //    hidApplyScriptName.HiddenExpress = string.Format("javascript('ApplyScriptFORTZValueChange',{0})", ddlApplyScript.XDataBind);

        //}
        //else if (LoginUser.CoCode == "M") {
        //    hidApplySealName.HiddenExpress = string.Format("javascript('ApplySealFORMValueChange',{0})", ddlApplySealType.XDataBind);
        //    hidApplyScriptName.HiddenExpress = string.Format("javascript('ApplyScriptFORMValueChange',{0})", ddlApplyScript.XDataBind);
        //}
        //else
        //{
        //    hidApplySealName.HiddenExpress = string.Format("javascript('ApplySealValueChange',{0})", ddlApplySealType.XDataBind);
        //    hidApplyScriptName.HiddenExpress = string.Format("javascript('ApplyScriptValueChange',{0})", ddlApplyScript.XDataBind);
        //}

        var OldSealUsageVal = formData.FRM023.OldSealUsage;
        if (OldSealUsageVal == "1")
        {
            spanOldSealType.Visible = true;
        }

        //dtpOldSealTakeDate.Enabled = true;
        //txtNewASNO.Enabled = true;
        if (bpStation == "J") {
            dtpOldSealTakeDate.Enabled = true;
            txtNewASNO.Enabled = true;
        }


        XLabel1.Text= PageLangs.Get("EForm217_Interviewee", "管制類別");
        InitializeLang();
        Bind(srv);
    }
    private void Bind(FRM023Service srv)
    {

        if (LoginUser.CoCode == "Z" || LoginUser.CoCode =="T")
        {

        }
        else if (LoginUser.CoCode == "M") {

        }
        else
        {

        }




    }


    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {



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
    <script src="../../scripts/eForm/eform023.js?20241105030"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <br />

                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_SealTypeId", "印鑑類別選擇")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblApplySealName" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_DocumentTypeId", "申請原因")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblApplyScriptName" runat="server"></aspxform:XLabel>
                            </div>
                        
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm217_Interviewee", "保管人")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblKeeperName" runat="server"></aspxform:XLabel>
                            </div>
                            
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_DocumentTypeId", "承辦刻印單位")%></span>
                            </div>
                        <%--取用R2表--%>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblSealDepartmentName" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                    <div class="row TBborder" id="OldKeeper_div">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm217_Interviewee", "原保管人")%>
                            </div>
                            <div class="col-10 ContentB">
                                <div class=" w-100">
                                    <aspxform:XLabel ID="lblOldKeeper" runat="server"></aspxform:XLabel>

                                    <div class="row TBborder" id="OldSealUsageF_div" style="display: none;">
                                <div class="row TBborder">
                            <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_DocumentTypeId", "資產編號")%></div>
                                <div class="col-6 ContentB BrText">           
                                    <aspxform:XTextBox ID="txtK01" runat="server" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>

                            <div class="row TBborder">
                                <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_DocumentTypeId", "印鑑類別")%></div>
                                <div class="col-6 ContentB BrText">
                                    <aspxform:XTextBox ID="txtK02" runat="server" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>
                                <div class="row TBborder">
                                <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_DocumentTypeId", "印鑑內容")%></div>
                                <div class="col-6 ">
                                    <aspxform:XTextBox ID="txtK03" runat="server" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>
                                <div class="row TBborder">
                                <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_DocumentTypeId", "原保管人")%></div>
                                <div class="col-6 ContentB BrText">
                                    <aspxform:XTextBox ID="txtK04" runat="server" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>
                                <div class="row TBborder">
                                <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_DocumentTypeId", "原盤點人")%></div>
                                <div class="col-6 ContentB BrText">
                                    <aspxform:XTextBox ID="txtK05" runat="server" CssClass="w-100"></aspxform:XTextBox>
                                </div>
                            </div>

                                        </div>


                                    
                           </div>
                                
                            </div>
                        </div>


                    <div class="row TBborder" id="OldSealUsage_div" >
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_DocumentTypeId", "舊印章處理方式")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblOldSealUsageName" runat="server"></aspxform:XLabel>

                                <span id="spanOldSealType" runat="server" visible="false">
                                    <aspxform:XLabel ID="XLabel1" runat=server text="" style="color: Blue; font-weight: bold;"></aspxform:XLabel>
                                    <aspxform:XLabel ID="lblOldSealTypeName" runat="server" style="color: Blue; font-weight: bold;"></aspxform:XLabel>
                                    </span>
                         
                            </div>
                        </div>

                    <br />
                    <table id="tbSealType" runat="server" style="display: none;">
                        <tr>
                            <td align="center" colspan="2" style="height: 24px">
                                <strong><span style="font-size: 14pt; color: #000099">印鑑類別選擇說明</span></strong></td>
                        </tr>
                        <tr style="background-color: #f1f1f1;">
                            <td class="text-left" style="height: 24px">
                                <%=PageLangs.Get("EForm023_remark", "印鑑類別")%></td>
                            <td class="text-left" style="height: 24px">
                                <%=PageLangs.Get("EForm023_remark", "說明")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_Details1", "(管制)財務印鑑(大)、(小)")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "專司銀行往來之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)登錄印鑑(大)、(小)")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "專司公司登記、註冊、變更之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)合約印鑑")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "專司公司對外簽訂合約之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)保險印鑑")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "專司公司辦理勞健保、團保、誠實保險…等保險作業之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)進出口印鑑")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "專司公司辦理進出口報關之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)發票章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "公司統一發票專用章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)收發章(公司)")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "專司公司收發信件、文件使用之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)收款章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "收款專用章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)單位用章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "不屬於前述印鑑類別，但包含公司名稱或部門或單位或工程專案…等名稱之印章。（如某部門專用章、工程專用章、工務所專用章…等。）")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)董事長／執行長／總經理專用章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "有董事長／執行長／總經理姓名之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(管制)其他")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "不屬於前述印鑑類別，但重要性高，需列入控管之印章")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(非管制)個人職章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "個人職務使用之印章，多為原子章型式。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(非管制)文書用章")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "使用於文書作業、減少重覆書寫之印章。")%></td>
                        </tr>
                        <tr>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "(非管制)其他")%></td>
                            <td class="text-left" style="border: 1px solid #808080;">
                                <%=PageLangs.Get("EForm023_remark", "不屬於前述印鑑類別之印章。")%></td>
                        </tr>
                        <tr>
                            <td colspan="2" style="height: 22px">
                                若有任何問題，歡迎洽詢稽核室！謝謝！</td>
                        </tr>
                    </table>

                    <div class="col-6" id="Keeper_div" style="display: none;">
                        <table class="table table-bordered" style="text-align: center;">
                            <thead class="table-secondary">
                                 <tr>
                                    <th colspan="2" style="border: #000000;"><%=PageLangs.Get("EForm023_remark", "印鑑保管人參考表")%></th>
                                </tr>
                                <tr>
                                    <th class="tg-0pky" style="width:40%;"><%=PageLangs.Get("EForm023_remark", "類別")%></th>
                                    <th class="tg-0pky" style="width:40%;"><%=PageLangs.Get("EForm023_remark", "保管單位")%></th>
                                </tr>
                                </thead>
                                <tbody>
                                <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "保險印鑑")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "人事主辦")%></td>
                                </tr>
                                <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "進出口印鑑")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "進出口部")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "發票章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "會計部")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "收發章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "總機櫃台")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "收款章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "部門祕書")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "單位用章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "部門祕書或個人")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "其他")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "申請人指定")%></td>
                                </tr>
                                </tbody>
                        </table>
                    </div>

                    <div class="col-6" id="KeeperForZ_div" style="display: none;">
                        <table class="table table-bordered" style="text-align: center;">
                            <thead class="table-secondary">
                                 <tr>
                                    <th colspan="2" style="border: #000000;"><%=PageLangs.Get("EForm023_remark", "印鑑保管人參考表")%></th>
                                </tr>
                                <tr>
                                    <th class="tg-0pky" style="width:40%;"><%=PageLangs.Get("EForm023_remark", "類別")%></th>
                                    <th class="tg-0pky" style="width:40%;"><%=PageLangs.Get("EForm023_remark", "保管單位")%></th>
                                </tr>
                                </thead>
                                <tbody>
                                <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "財務章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "財務部主管")%></td>
                                </tr>
                                <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "公章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "副總經理")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "法人章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "副總經理")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "合同專用章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "副總經理")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "發票專用章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "財務部主管")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "總經理章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "副總經理")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "收發章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "行政部主管")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "單位印章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "行政部主管")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "工地專用章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "工地主任")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "竣工圖章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "申請人指定")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "其他")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "工地主任")%></td>
                                </tr>
                                </tbody>
                        </table>
                    </div>

                    <div class="col-6" id="KeeperForM_div" style="display: none;">
                        <table class="table table-bordered" style="text-align: center;">
                            <thead class="table-secondary">
                                 <tr>
                                    <th colspan="2" style="border: #000000;"><%=PageLangs.Get("EForm023_remark", "印鑑保管人參考表")%></th>
                                </tr>
                                <tr>
                                    <th class="tg-0pky" style="width:40%;"><%=PageLangs.Get("EForm023_remark", "類別")%></th>
                                    <th class="tg-0pky" style="width:40%;"><%=PageLangs.Get("EForm023_remark", "保管單位")%></th>
                                </tr>
                                </thead>
                                <tbody>
                                    	
                                <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "保險印鑑")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "母公司 - 人事主辦")%></td>
                                </tr>
                                <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "進出口印鑑")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "母公司 - 進出口部")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "發票章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "母公司 - 會計部")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "收發章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "管理單位")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "收款章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "部門祕書")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "單位用章")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "部門祕書或個人")%></td>
                                </tr>
                                    <tr class="bg-white">
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "其他")%></td>
                                    <td class="tg-0pky"><%=PageLangs.Get("EForm023_remark", "申請人指定")%></td>
                                </tr>
                                </tbody>
                        </table>
                    </div>
                    <br />
                    
                    <%--重複印鑑資訊--%>
                    <div class="table-responsive-sm" id="DuplicateSeal_div">
                      <div class="row TBborder">
                        <div class="col-12 TitleTleft bg-gray ">
                            <aspxform:XLabel ID="lblDuplicateSeal" runat="server" Text="重複印鑑資訊" CssClass="font-red"></aspxform:XLabel>
                        </div>
                      </div>
                   

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_DocumentTypeId", "資產編號")%></div>
                        <div class="col-6 ContentB BrText">
                            <aspxform:XLabel ID="lblOldAsno_Ex" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_DocumentTypeId", "印鑑類別")%></div>
                        <div class="col-6 ContentB BrText">
                            <aspxform:XLabel ID="lblOldAsDesc_Ex" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_DocumentTypeId", "印鑑內容")%></div>
                        <div class="col-6 ContentB BrText">
                            <aspxform:XLabel ID="lblOldMemo_Ex" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_DocumentTypeId", "原保管人")%></div>
                        <div class="col-6 ContentB BrText">
                            <aspxform:XLabel ID="lblOldKeepUser_Ex" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_DocumentTypeId", "原盤點人")%></div>
                        <div class="col-6 ContentB BrText">
                            <aspxform:XLabel ID="lblOldErpEmpno_Ex" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                </div>

                    <br />
                    <%--k2樣式--%>
                    <table id="tbKeeper" style="display: none;">
                                        <tr>
                                            <td align="center" colspan="2" style="height: 22px">
                                                印鑑保管人參考表</td>
                                        </tr>
                                        <tr style="background-color: #f1f1f1;">
                                            <td class="text-left">
                                                類別</td>
                                            <td class="text-left">
                                                保管單位</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                保險印鑑</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                人事主辦</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                進出口印鑑</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                進出口部</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                發票章</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                會計部</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                收發章</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                總機櫃台</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                收款章</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                部門祕書</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                單位用章</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                部門祕書或個人</td>
                                        </tr>
                                        <tr>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                其他</td>
                                            <td class="text-left" style="border: 1px solid #808080;">
                                                申請人指定</td>
                                        </tr>
                                        <tr>
                                            <td colspan="2" style="height: 22px">
                                                若有任何問題，歡迎洽詢稽核室！謝謝！</td>
                                        </tr>
                                    </table>
                    <table id="tbKeeperForM" style="width: 295px; display: none; border: #000000" class="s9lh14ls1"
                        border="1" cellpadding="2" cellspacing="0">
                        <tr>
                            <td align="center" colspan="2" style="height: 22px">
                                印鑑保管人參考表</td>
                        </tr>
                        <tr style="background-color: #f1f1f1;">
                            <td>
                                類別</td>
                            <td>
                                保管單位</td>
                        </tr>
                        <tr>
                            <td>
                                保險印鑑</td>
                            <td>
                                母公司 - 人事主辦</td>
                        </tr>
                        <tr>
                            <td>
                                進出口印鑑</td>
                            <td>
                                母公司 - 進出口部</td>
                        </tr>
                        <tr>
                            <td>
                                發票章</td>
                            <td>
                                母公司 - 會計部</td>
                        </tr>
                        <tr>
                            <td style="height: 21px">
                                收發章</td>
                            <td style="height: 21px">
                                管理單位</td>
                        </tr>
                        <tr>
                            <td>
                                收款章</td>
                            <td>
                                部門祕書</td>
                        </tr>
                        <tr>
                            <td>
                                單位用章</td>
                            <td>
                                部門祕書或個人</td>
                        </tr>
                        <tr>
                            <td>
                                其他</td>
                            <td>
                                申請人指定</td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                若有任何問題，歡迎洽詢稽核室！謝謝！</td>
                        </tr>
                    </table>
                    <table id="tbKeeperForZ" style="width: 295px; display: none; border: #000000" class="s9lh14ls1"
                        border="1" cellpadding="2" cellspacing="0">
                        <tr>
                            <td align="center" colspan="2" style="height: 22px">
                                印鑑保管人參考表</td>
                        </tr>
                        <tr style="background-color: #f1f1f1;">
                            <td>
                                類別</td>
                            <td>
                                保管單位</td>
                        </tr>
                        <tr>
                            <td>
                                財務章</td>
                            <td>
                                財務部主管</td>
                        </tr>
                        <tr>
                            <td>
                                公章</td>
                            <td>
                                副總經理</td>
                        </tr>
                        <tr>
                            <td>
                                法人章</td>
                            <td>
                                副總經理</td>
                        </tr>
                        <tr>
                            <td style="height: 21px">
                                合同專用章</td>
                            <td style="height: 21px">
                                副總經理</td>
                        </tr>
                        <tr>
                            <td>
                                發票專用章</td>
                            <td>
                                財務部主管</td>
                        </tr>
                        <tr>
                            <td>
                                總經理章</td>
                            <td>
                                副總經理</td>
                        </tr>
                        <tr>
                            <td>
                                收發章</td>
                            <td>
                                行政部主管</td>
                        </tr>
                        <tr>
                            <td>
                                單位印章</td>
                            <td>
                                行政部主管</td>
                        </tr>
                        <tr>
                            <td>
                                工地專用章</td>
                            <td>
                                工地主任</td>
                        </tr>
                        <tr>
                            <td>
                                竣工圖章</td>
                            <td>
                                工地主任</td>
                        </tr>
                        <tr>
                            <td>
                                其他</td>
                            <td>
                                申請人指定</td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                若有任何問題，歡迎洽詢稽核室！謝謝！</td>
                        </tr>
                    </table>
                    <%--k2樣式--%>


                    <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                <%--<aspxform:XLabel ID="lblStage1Title" runat="server" CssClass="fw-bold"></aspxform:XLabel>--%>
                                 ■<%=PageLangs.Get("EForm023_remark", "申請事由及用途說明")%>
                            </div> 
                        </div>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 ContentB d-flex align-items-center pt-1 pb-1">
                                <uc3:ucHtmlText ID="uctApplyReason" runat="server" />
                            </div>
                        </div>
                    <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                 ■<%=PageLangs.Get("EForm217_ApplyReason", "刻印內容")%>
                            </div> 
                        </div>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 ContentB d-flex align-items-center pt-1 pb-1">
                                <uc3:ucHtmlText ID="uctSealContent" runat="server" />
                            </div>
                        </div>
                    <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                 ■<%=PageLangs.Get("EForm217_remark", "刻印格式說明")%>
                            </div> 
                        </div>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 ContentB d-flex align-items-center pt-1 pb-1">
                                <uc3:ucHtmlText ID="uctDescription" runat="server" />
                            </div>
                        </div>

                     <br />                            

                    <br />

                    <div class="mt-4">
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" IsShowUploader="true"/>
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="true" />
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true" />
                            <div class="not007" id="DesignRemark" >
                                <h2 class="SubTitle" ><%=PageLangs.Get("EForm023_caption1", "管制印鑑資產編號")%> <aspxform:XTextBox ID="txtNewASNO" Style="width: 121px;" BorderWidth=1 BorderColor=#DCDCDC runat=server Enabled="false"></aspxform:XTextBox>
                                </h2>                        
                            </div>
                        <div class="not007" id="DesignRemark1" >
                                <h2 class="SubTitle" ><%=PageLangs.Get("EForm023_caption1", "原印鑑註銷：")%>
                                    <aspxform:XTextBox ID="disAsstatus" runat="server" HiddenInput="true" ></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblAsstatus" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                    <asp:ListItem Value="1" id="rblAsstatus_1" type="radio" name="AsstatusOptions" Text="尚未註銷" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblAsstatus_2" type="radio" name="AsstatusOptions" Text="已註銷"></asp:ListItem>
                                </aspxform:XRadioButtonList>
         
                                    
                                </h2>     
                            
                            <h2 class="SubTitle" ><%=PageLangs.Get("EForm023_caption1", "資產處分日期：")%><aspxform:XDateTimePicker ID="dtpOldSealTakeDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"/>
                                </h2>
                            </div>
                        <div class="not007" id="DesignRemark2">
                                <h2 class="SubTitle" ><%=PageLangs.Get("EForm023_caption1", "戳印欄位")%>
                                </h2>                        
                            </div>
                        <div class="not007" id="DesignRemar3" >
                            <aspxform:XTextBox ID="XTextBox1" runat="server" ForeColor="Black" BorderColor="#DCDCDC" CssClass="s9lh14ls1 w-100" Font-Underline="False"
                                            Enabled="false" Height="63px"  BorderWidth="2px"></aspxform:XTextBox>
                            </div>
                        <br/>

                        <div>
                            <table style="width: 197px; border: 0px;">
                                <tr>
                                    <td style="width: 197px; height: 21px" align="center">
                                        <asp:Label ID="lblSign4_Title" runat="server"  Font-Underline="False"
                                            Text=""/><%=PageLangs.Get("EForm217_remark", "保管人簽名")%></td>
                                </tr>
                                <tr>
                                    <td style="width: 197px; height: 18px">
                                        <asp:Label ID="lblSign4_Name" runat="server" BorderWidth="1px" CssClass="s9lh14ls1"
                                            Font-Underline="False" ForeColor="Black" Height="36px" Width="177px" /></td>
                                </tr>
                            </table>
                        </div>
                        <div class="not007" id="DesignRemarkA" >
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm023_caption", "備註")%>
                        </h2>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm023_caption_1", "1、驗收與請款：")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            &nbsp;<%=PageLangs.Get("EForm023_caption_11", "(1)由行政承辦刻印者，在表單流程結束後，由行政承辦列印此表單予會計作為請款憑證。(管制印鑑的請款憑證不用蓋戳印；非管制印鑑的請款憑證要蓋戳印）。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            &nbsp;<%=PageLangs.Get("EForm023_caption_12", "(2)由工地以零用金自行刻印者，需將完成簽核流程的表單附於零用金報支單後，以供核對。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_caption_2", "2、戳印留存：管制印鑑另留存一份戳印文件作為印鑑卡，經欄位下方指定人員簽名後，由行政歸檔。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_caption_3", "3、管制類印鑑若重製或註銷，需繳回原印鑑至行政單位，由其保管或銷毀。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_caption_4", "4、如欲購買現成(毋需刻製)便章，請使用「文具用品請購單」。")%>
                        </p>
                        
                    </div>

                        <div class="not007" id="DesignRemarkZ" >
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm023_caption", "備註")%>
                        </h2>

                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_captionZ_2", "1、驗收與請款： 表單流程結束後，由行政承辦列印此表單予會計作為請款憑證。(管制印鑑的請款憑證不用蓋戳印；非管制印鑑的請款憑證要蓋戳印）。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_captionZ_3", "2、戳印留存：管制印鑑另留存一份戳印文件作為印鑑卡，經欄位下方指定人員簽名後，由行政歸檔。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_captionZ_4", "3、管制類印鑑若重製或註銷，需繳回原印鑑至行政單位，由其保管或銷毀。")%>
                        </p>
                        
                    </div>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" HasSave="True"/>
                    </div>
                </div>
            </section>


            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidIsShowApproveType" runat="server" />
                <input type="hidden" id="hidCocode" runat="server">
                <aspxform:XLabel ID="hidApplyScript" runat="server" style="display: none;"></aspxform:XLabel>
                <aspxform:XLabel ID="hidOldSealUsage" runat="server" style="display: none;"></aspxform:XLabel>
                
            </div>
            <div Style="display: none">
                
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
                debugger;
			//送件前事件
            return approveDoTransaction(data);
		};
		
        TOPCO.FnsReady.push(function (data) {
            //表單載入後事件
            debugger;
            var bpStation = $("#hidBpStation").val();
            //$("#txtOldSealTakeDate").prop("disabled", false);
            //if (bpStation == 'J') {
            //    $("#txtOldSealTakeDate").prop("disabled", false);
                    
            //}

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

        //必填欄位
            validateMsg = {
            dtpOldSealTakeDateValue: '<%= PageLangs.Get("eform023_dtpOldSealTakeDateValue","管制印鑑資產編號必填") %>',
            NewASNOValue: '<%= PageLangs.Get("eform023_NewASNOValue","印鑑類別是管制章且申請原因是原始申請或重置或原始申請－新設公司或原始申請－新設門市時管制印鑑資產編號必填") %>',
            NewASNOValuelength: '<%= PageLangs.Get("eform023_NewASNOValuelength","編號應大於10碼") %>',



        };
        valueText = {
            titleText: '<%= PageLangs.Get("eform023_titleText", "印章制廢申請")%>',
            yes: '<%= PageLangs.Get("eform023_yes", "是")%>',
            no: '<%= PageLangs.Get("eform023_no", "否")%>',

        };

        </script>
    </form>
</body>
</html>
