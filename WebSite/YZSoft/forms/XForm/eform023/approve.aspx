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
        var masterTable = "FRM023";
        var srv = new FRM023Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform023_FormName", "印章制廢申請表");
        var bpStation = GetBPstation();
        hidBpStation.Value = GetBPstation();
        //var hidCocode = LoginUser.CoCode;


        var formData = GetFormData<Form023Data>();
        //var OldSealUsageVal = formData.FRM023.OldSealUsage;
        //if (OldSealUsageVal == "1") { 
        //lblOldSealTypeName.Visible = true;
        //}
        hidCocode.Value = formData.FRM023.CoCode;

        lblApplySealName.XDataBind = lblApplySealName.GetBPMBindingString(masterTable);
        hidApplySealType.XDataBind = hidApplySealType.GetBPMBindingString(masterTable);
        hidApplySeal.XDataBind = hidApplySeal.GetBPMBindingString(masterTable);
        lblApplyScriptName.XDataBind = lblApplyScriptName.GetBPMBindingString(masterTable);
        hidApplyScript.XDataBind = hidApplyScript.GetBPMBindingString(masterTable);
        lblKeeperName.XDataBind = lblKeeperName.GetBPMBindingString(masterTable);
        lblKeeper.XDataBind = lblKeeper.GetBPMBindingString(masterTable);
        lblSealDepartmentName.XDataBind = lblSealDepartmentName.GetBPMBindingString(masterTable);

        //lblOldKeeper.XDataBind = lblOldKeeper.GetBPMBindingString(masterTable);
        lblOldSealUsageName.XDataBind = lblOldSealUsageName.GetBPMBindingString(masterTable);
        hidOldSealUsage.XDataBind = hidOldSealUsage.GetBPMBindingString(masterTable);

        lblOldSealTypeName.XDataBind = lblOldSealTypeName.GetBPMBindingString(masterTable);
        //hidOldSealUsage.XDataBind = hidOldSealUsage.GetBPMBindingString(masterTable);
        hidOldKeeper.XDataBind = hidOldKeeper.GetBPMBindingString(masterTable);
        hidOldKeeperID.XDataBind = hidOldKeeperID.GetBPMBindingString(masterTable);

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
        hidmultiCustodians.XDataBind = hidmultiCustodians.GetBPMBindingString(masterTable);
        hidisControl.XDataBind = hidisControl.GetBPMBindingString(masterTable);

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
        if(FormSetting.IsShowReportTo && bpStation.Equals("D") && LoginUser.UserID.Equals(srv.ReportToPreSigner(formData, LoginUser)) && srv.CheckSupervisorGC(formData, LoginUser)) 
        { 
            uceFormApply.HasReportTo = true;
            hidIsReportToChairman.Value = "NO";
        }

        var OldSealUsageVal = formData.FRM023.OldSealUsage;
        if (OldSealUsageVal == "1")
        {
            spanOldSealType.Visible = true;
        }
        if (bpStation == "F") {//F-行政人員，需要上傳印鑑圖檔
            uceFormFileUpload.ReadOnly = false;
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
    <script src="../../scripts/eForm/eform023.js?20250417001"></script>

    <style>
    .not00777 .SubTitle {
        display: flex;
        align-items: center;
    }

    .not00777 .SubTitle .label {
        margin-right: 10px;
        white-space: nowrap; /* 確保文字不會換行 */
    }

    .not00777 .SubTitle .radioList {
        display: inline-block;
    }
</style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <br />

                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_ApplySealType", "印鑑類別選擇")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblApplySealName" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_ApplyScript", "申請原因")%></span>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblApplyScriptName" runat="server"></aspxform:XLabel>
                            </div>
                        
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm023_atcKeeper", "保管人")%>
                            </div>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblKeeperName" runat="server"></aspxform:XLabel>
                                <aspxform:XLabel ID="lblKeeper" runat="server" style="display: none;"></aspxform:XLabel>
                                
                            </div>
                            
                        </div>
                    <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_SealDepartmentName", "承辦刻印單位")%></span>
                            </div>
                        <%--取用R2表--%>
                            <div class="col-10 ContentB">
                                <aspxform:XLabel ID="lblSealDepartmentName" runat="server"></aspxform:XLabel>
                            </div>
                        </div>
                    <div class="row TBborder" id="OldKeeper_div">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm023_OldKeeper", "原保管人")%>
                            </div>
                            <div class="col-10 ContentB">
                                <div class=" w-100">
                                    <%--<aspxform:XLabel ID="lblOldKeeper" runat="server"></aspxform:XLabel>--%>

                                    <div class="row TBborder" id="OldSealUsageF_div">
                                <div class="row TBborder">
                            <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_asno", "資產編號")%></div>
                                <div class="col-6 ContentB BrText">           
                                    <aspxform:XLabel ID="lblOldAsno_Ex" runat="server"></aspxform:XLabel>
                                </div>
                            </div>

                            <div class="row TBborder">
                                <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK02", "印鑑類別")%></div>
                                <div class="col-6 ContentB BrText">
                                    <aspxform:XLabel ID="lblOldAsDesc_Ex" runat="server"></aspxform:XLabel>
                                </div>
                            </div>
                                <div class="row TBborder">
                                <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK03", "印鑑內容")%></div>
                                <div class="col-6 ContentB BrText">
                                    <aspxform:XLabel ID="lblOldMemo_Ex" runat="server"></aspxform:XLabel>
                                </div>
                            </div>
                                <div class="row TBborder">
                                <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK04", "原保管人")%></div>
                                <div class="col-6 ContentB BrText">
                                    <aspxform:XLabel ID="lblOldKeepUser_Ex" runat="server"></aspxform:XLabel>
                                </div>
                            </div>
                                <div class="row TBborder">
                                <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK05", "原盤點人")%></div>
                                <div class="col-6 ContentB BrText">
                                    <aspxform:XLabel ID="lblOldErpEmpno_Ex" runat="server"></aspxform:XLabel>
                                </div>
                            </div>

                                        </div>


                                    
                           </div>
                                
                            </div>
                        </div>


                    <div class="row TBborder" id="OldSealUsage_div" >
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <span><%=PageLangs.Get("eform023_OldSealUsage", "舊印章處理方式")%></span>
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
                    
                    <%--重複印鑑資訊--%>
                    <div class="table-responsive-sm" id="DuplicateSeal_div" style="display: none;">
                      <div class="row TBborder">
                        <div class="col-12 TitleTleft bg-gray ">
                            <aspxform:XLabel ID="lblDuplicateSeal" runat="server" Text="重複印鑑資訊" CssClass="font-red"></aspxform:XLabel>
                        </div>
                      </div>
                   

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_asno", "資產編號")%></div>
                        <div class="col-6 ContentB BrText">
                            <aspxform:XLabel ID="lblRedOldAsno_Ex" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK02", "印鑑類別")%></div>
                        <div class="col-6 ContentB BrText">
                            <aspxform:XLabel ID="lblRedOldAsDesc_Ex" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK03", "印鑑內容")%></div>
                        <div class="col-6 ContentB BrText">
                            <aspxform:XLabel ID="lblRedOldMemo_Ex" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK04", "原保管人")%></div>
                        <div class="col-6 ContentB BrText">
                            <aspxform:XLabel ID="lblRedOldKeepUser_Ex" runat="server"></aspxform:XLabel> 
                        </div> <%--OldKeeperName--%>
                            <aspxform:XTextBox ID="hidOldKeeper" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidOldKeeperID" runat="server" HiddenInput="true"></aspxform:XTextBox>
                    </div>
                        <div class="row TBborder">
                        <div class="col-2 Title bg-gray"><%=PageLangs.Get("eform023_txtK05", "原盤點人")%></div>
                        <div class="col-6 ContentB BrText">
                            <aspxform:XLabel ID="lblRedOldErpEmpno_Ex" runat="server"></aspxform:XLabel>
                        </div>
                            <aspxform:XTextBox ID="hidOldErpEmpno" runat="server" HiddenInput="true"></aspxform:XTextBox>
                    </div>
                </div>

                    <br />


                    <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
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
                                 ■<%=PageLangs.Get("EForm023_SealContent", "刻印內容")%>
                            </div> 
                        </div>
                        <div class="row TBborder " runat="server">
                            <div class="col-12 ContentB d-flex align-items-center pt-1 pb-1">
                                <uc3:ucHtmlText ID="uctSealContent" runat="server" />
                            </div>
                        </div>
                    <div class="row TBborder " runat="server">
                            <div class="col-12 Title bg-gray d-flex justify-content-start text-left">
                                 ■<%=PageLangs.Get("EForm023_Description", "刻印格式說明")%>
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
                                <h2 class="SubTitle" ><%=PageLangs.Get("EForm023_caption1", "管制印鑑資產編號")%> <aspxform:XTextBox ID="txtNewASNO" Style="width: 242px;" BorderWidth=1 BorderColor=#DCDCDC runat=server Enabled="false"></aspxform:XTextBox>
                                </h2>                        
                            </div>
                        <div class="not00777" id="DesignRemark1" >
                                <h2 class="SubTitle" >
                                    <span><%=PageLangs.Get("EForm023_caption2", "原印鑑註銷：")%></span>
                                    <aspxform:XTextBox ID="disAsstatus" runat="server" HiddenInput="true"></aspxform:XTextBox>
        <span class="radioList">
            <aspxform:XRadioButtonList ID="rblAsstatus" runat="server" RepeatDirection="Horizontal" Enabled="false">
                <asp:ListItem Value="1" id="rblAsstatus_1" name="AsstatusOptions" Text="尚未註銷" Selected="True"></asp:ListItem>
                <asp:ListItem Value="2" id="rblAsstatus_2" name="AsstatusOptions" Text="已註銷"></asp:ListItem>
            </aspxform:XRadioButtonList>
        </span>
                                    
<%--<aspxform:XTextBox ID="disAsstatus" runat="server" HiddenInput="true" ></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblAsstatus" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                    <asp:ListItem Value="1" id="rblAsstatus_1" name="AsstatusOptions" Text="尚未註銷" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblAsstatus_2" name="AsstatusOptions" Text="已註銷" ></asp:ListItem>
                                </aspxform:XRadioButtonList>--%>

                                </h2>     
                            
                            <h2 class="SubTitle" ><%=PageLangs.Get("EForm023_caption5", "資產處分日期：")%><aspxform:XDateTimePicker ID="dtpOldSealTakeDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" Enabled="false"/>
                                </h2>
                            </div>
                        <div class="not007" id="DesignRemark2">
                                <h2 class="SubTitle" ><%=PageLangs.Get("EForm023_caption6", "戳印欄位")%>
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
                                            Text=""/><%=PageLangs.Get("EForm023_Sign4_Name", "保管人簽名")%></td>
                                </tr>
                                <tr>
                                    <td style="width: 197px; height: 18px">
                                        <asp:Label ID="lblSign4_Name" runat="server" BorderWidth="1px" CssClass="s9lh14ls1"
                                            Font-Underline="False" ForeColor="Black" Height="36px" Width="177px" /></td>
                                </tr>
                            </table>
                        </div>
                        <div class="not007" id="div_DesignRemarkA" style="display: none;">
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
                            <%=PageLangs.Get("EForm023_caption_2", "2、戳印留存：管制印鑑另留存一份戳印文件作為印鑑卡，經欄位下方指定人員簽名後，由行政歸檔。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm023_caption_3", "3、管制類印鑑若重製或註銷，需繳回原印鑑至行政單位，由其保管或銷毀。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm023_caption_4", "4、如欲購買現成(毋需刻製)便章，請使用「文具用品請購單」。")%>
                        </p>
                        
                    </div>

                        <div class="not007" id="div_DesignRemarkZ" style="display: none;">
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm023_caption", "備註")%>
                        </h2>

                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm023_captionZ_2", "1、驗收與請款： 表單流程結束後，由行政承辦列印此表單予會計作為請款憑證。(管制印鑑的請款憑證不用蓋戳印；非管制印鑑的請款憑證要蓋戳印）。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm023_captionZ_3", "2、戳印留存：管制印鑑另留存一份戳印文件作為印鑑卡，經欄位下方指定人員簽名後，由行政歸檔。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm023_captionZ_4", "3、管制類印鑑若重製或註銷，需繳回原印鑑至行政單位，由其保管或銷毀。")%>
                        </p>
                        
                    </div>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server"/>
                    </div>
                </div>
            </section>


            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidIsShowApproveType" runat="server" />
                <input type="hidden" id="hidCocode" runat="server">
                <input type="hidden" id="hidIsReportToChairman" runat="server" />
                <input type="hidden" id="hidGroupChairman" runat="server">
            </div>
            <div Style="display: none">
                <aspxform:XLabel ID="hidApplyScript" runat="server" style="display: none;"></aspxform:XLabel>
                <aspxform:XLabel ID="hidOldSealUsage" runat="server" style="display: none;"></aspxform:XLabel>
                <aspxform:XLabel ID="hidApplySealType" runat="server" style="display: none;"></aspxform:XLabel>
                <aspxform:XLabel ID="hidApplySeal" runat="server" style="display: none;"></aspxform:XLabel>
                <aspxform:XLabel ID="hidmultiCustodians" runat="server" style="display: none;"></aspxform:XLabel>
                <aspxform:XLabel ID="hidisControl" runat="server" style="display: none;"></aspxform:XLabel>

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
                
                $("#OldSealUsageF_div").show();
                var Cocode = $("#hidCocode").val();
                if (Cocode == "Z") {
                    $("#div_DesignRemarkZ").show();
                    $("#div_DesignRemarkA").hide();

                }
                else {
                    $("#div_DesignRemarkZ").hide();
                    $("#div_DesignRemarkA").show();
                }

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
                dtpOldSealTakeDateValue: '<%= PageLangs.Get("eform023_dtpOldSealTakeDateValue","資產處分日期必填") %>',
                NewASNOValue: '<%= PageLangs.Get("eform023_NewASNOValue","印鑑資產編號必填") %>',
                NewASNOValuelength: '<%= PageLangs.Get("eform023_NewASNOValuelength","編號應大於10碼") %>',
                AttachFilesValue: '<%= PageLangs.Get("eform023_AttachFilesValue","需上傳印鑑圖檔") %>',

            };
            valueText = {
                titleText: '<%= PageLangs.Get("eform023_titleText", "印章制廢申請")%>',
                yes: '<%= PageLangs.Get("eform023_yes", "是")%>',
                no: '<%= PageLangs.Get("eform023_no", "否")%>',

            };
            valMsg = {
                lblplayText1: '<%= PageLangs.Get("eform023_lblplayText1", "(印鑑類別：")%>',
                lblplayText2: '<%= PageLangs.Get("eform023_lblplayText2", "，申請原因：")%>',
                lblplayText3: '<%= PageLangs.Get("eform023_lblplayText3", "重複印鑑資訊如下，請勿重覆申請，如重新刻製請選擇[重製]")%>',
                lblplayText4: '<%= PageLangs.Get("eform023_lblplayText4", "，舊印章處理方式：")%>',

                lblplayText5: '<%= PageLangs.Get("eform023_lblplayText5", "(管制類別：")%>',
                lblplayText6: '<%= PageLangs.Get("eform023_lblplayText6", "重複印鑑資訊")%>',
            };
        </script>
    </form>
    
</body>
</html>
