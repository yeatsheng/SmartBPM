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
        //uceFormHeader.FormName = PageLangs.Get("eform054_FormName", "停車位(台北汽車臨停)申請單");


        var masterTable = "FRM054";
        var srv = new FRM054Service(_dbSrv);
        var formName = PageLangs.Get("eform054_FormName", "停車位(台北汽車臨停)申請單");
        Title = formName;
        uceFormHeader.FormName = formName;
        // 多國語處理
        //InitializeLang();

        #region BPM綁定主表資料欄位
        ddlApplicationType.XDataBind = ddlApplicationType.GetBPMBindingString(masterTable);
        rblCarClass.XDataBind = rblCarClass.GetBPMBindingString(masterTable);
        txtCarNO.XDataBind = txtCarNO.GetBPMBindingString(masterTable);//車輛牌照號碼
        txtCarType.XDataBind = txtCarType.GetBPMBindingString(masterTable);
        txtCarColor.XDataBind = txtCarColor.GetBPMBindingString(masterTable);
        txtCarCC.XDataBind = txtCarCC.GetBPMBindingString(masterTable);
        dptUseDate.XDataBind = dptUseDate.GetBPMBindingString(masterTable);
        rblCarportType.XDataBind = rblCarportType.GetBPMBindingString(masterTable);
        txtVisitor.XDataBind = txtVisitor.GetBPMBindingString(masterTable);
        ddlUseTimeS.XDataBind = ddlUseTimeS.GetBPMBindingString(masterTable);
        ddlUseTimeE.XDataBind = ddlUseTimeE.GetBPMBindingString(masterTable);
        #endregion
        ddlApplicationType.HiddenExpress = string.Format("javascript('ddlAppTypechangeapply',{0})", ddlApplicationType.XDataBind);

        //if (Request["did"] != null)
        //{
        //    hfIsReject.Value = "N";
        //}
        //else if (Request["tid"] != null)
        //{
        //    hfIsReject.Value = "Y";
        //}
        //hfJsonFormData.Value = GetJsonFormData<Form054Data>();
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
                    
                    <div class="row TBborder mt-4">
                        
                        <div class="col-2 Title bg-light-gray">
                            <span class="font-red">*</span>
                            <%= PageLangs.Get("eform094_label_AnnounceRange","申請種類") %>
                        </div>
                        <div class="col-md-8 col-sm-9 ContentB">
                            <aspxform:XDropDownList ID="ddlApplicationType" runat="server">
                                <asp:ListItem Value="0" Text="請選擇"></asp:ListItem>
                                <asp:ListItem Value="1" Text="停車位申請單"></asp:ListItem>
                                <asp:ListItem Value="2" Text="台北汽車臨停申請單"></asp:ListItem>
                                
                            </aspxform:XDropDownList>

                        </div>
                        
                    </div>
                    <div class="row TBborder" id="div_parking">

                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm112_MailSource", "車輛類別")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="disMailSource" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblCarClass" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblCarClass_1" type="radio" name="CarClassOptions" Text="機車" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblCarClass_2" type="radio" name="CarClassOptions" Text="轎車"></asp:ListItem>
                                    <asp:ListItem Value="3" id="rblCarClass_3" type="radio" name="CarClassOptions" Text="休旅車"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                        </div>
      
                        <div class="row TBborder" >
                        <div class="col-2 Title bg-gray" id="ParkingCarNo">
                            <%=PageLangs.Get("EForm112_MailNumber", "車輛牌照號碼")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XTextBox ID="txtCarNO" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray" >	
                            <%=PageLangs.Get("EForm112_ExpressCompany", "車輛型式")%>
                        </div>
                        <div class="col-4 ContentA AlignL" >
                            <aspxform:XTextBox ID="txtCarType" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        
                            <aspxform:XDropDownList ID="ddlCarType" runat="server" > 
                                    <asp:ListItem Value="00" >轎車</asp:ListItem>
                                    <asp:ListItem Value="01">休旅車</asp:ListItem>

                                </aspxform:XDropDownList>
                        </div>

                            <%--<div class="col-4 ContentA AlignL" id="TempCarType">
                                <aspxform:XDropDownList ID="ddlCarType" runat="server">
                                    <asp:ListItem Value="00" >轎車</asp:ListItem>
                                    <asp:ListItem Value="01">休旅車</asp:ListItem>

                                </aspxform:XDropDownList>
                            </div>--%>
                    </div>


                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm112_MailNumber", "顏色")%>
                            </div>
                            <div class="col-4 ContentA AlignL">
                                <aspxform:XTextBox ID="txtCarColor" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                            <div class="col-2 Title bg-gray" id="ParkingCarCCTit">
                                <%=PageLangs.Get("EForm112_ExpressCompany", "排氣量")%>
                            </div>
                            <div class="col-4 ContentA AlignL" id="ParkingCarCC">
                                <aspxform:XTextBox ID="txtCarCC" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>

                            <div class="col-2 Title bg-gray" id="TempVisitorTit">
                                <%=PageLangs.Get("EForm112_ExpressCompany", "來賓姓名或單位")%>
                            </div>
                            <div class="col-4 ContentA AlignL" id="TempVisitor">
                                <aspxform:XTextBox ID="txtVisitor" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            </div>
                        </div>
                        <div class="row TBborder" id="ParkingDate">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm112_MailNumber", "需求日期")%>
                            </div>
                            <div class="col-4 ContentA AlignL" id="changedate1">
                                <aspxform:XDateTimePicker ID="dptUseDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                            </div>
                            <div class="col-2 Title bg-gray" id="changedate2">
                                <%=PageLangs.Get("EForm112_ExpressCompany", "車位種類")%>
                            </div>
                            <div class="col-4 tr-box" id="changedate3">
                                <aspxform:XTextBox ID="disCarportType" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblCarportType" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblCarportType_1" name="MailTypeOptions" Text="免費停車位" Selected="True"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblCarportType_2" name="MailTypeOptions" Text="收費停車位" ></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            </div>
                    


                            <%--<div class="col-3 ContentA AlignL" id="date1">

                            </div>--%>

                            <div class="col-2 ContentB" id="date2">
                               <aspxform:XLabel ID="XLabel1" runat="server" Text="自"><%=PageLangs.Get("EForm012_CheckItemMark", "自")%></aspxform:XLabel>
                                <aspxform:XDropDownList ID="ddlUseTimeS" runat="server">
                                    <asp:ListItem Value="08:00" >08:00</asp:ListItem>
                                    <asp:ListItem Value="08:30">08:30</asp:ListItem>
                                    <asp:ListItem Value="09:00" >09:00</asp:ListItem>
                                    <asp:ListItem Value="09:30" >09:30</asp:ListItem>
                                    <asp:ListItem Value="10:00" >10:00</asp:ListItem>
                                    <asp:ListItem Value="10:30" >10:30</asp:ListItem>
                                    <asp:ListItem Value="11:00" >11:00</asp:ListItem>
                                    <asp:ListItem Value="11:30" >11:30</asp:ListItem>
                                    <asp:ListItem Value="12:00" >12:00</asp:ListItem>
                                    <asp:ListItem Value="12:30" >12:30</asp:ListItem>
                                    <asp:ListItem Value="13:00" >13:00</asp:ListItem>
                                    <asp:ListItem Value="13:30" >13:30</asp:ListItem>
                                    <asp:ListItem Value="14:00" >14:00</asp:ListItem>
                                    <asp:ListItem Value="14:30" >14:30</asp:ListItem>
                                    <asp:ListItem Value="15:00" >15:00</asp:ListItem>
                                    <asp:ListItem Value="15:30" >15:30</asp:ListItem>
                                    <asp:ListItem Value="16:00" >16:00</asp:ListItem>
                                    <asp:ListItem Value="16:30" >16:30</asp:ListItem>
                                    <asp:ListItem Value="17:00" >17:00</asp:ListItem>
                                    <asp:ListItem Value="17:30" >17:30</asp:ListItem>
                                    <asp:ListItem Value="18:00" >18:00</asp:ListItem>
                                    <asp:ListItem Value="18:30" >18:30</asp:ListItem>
                                    <asp:ListItem Value="19:00" >19:00</asp:ListItem>
                                    <asp:ListItem Value="19:30" >19:30</asp:ListItem>
                                    <asp:ListItem Value="20:00" >20:00</asp:ListItem>
                                    <asp:ListItem Value="20:30" >20:30</asp:ListItem>
                                    <asp:ListItem Value="21:00" >21:00</asp:ListItem>
                                    <asp:ListItem Value="21:30" >21:30</asp:ListItem>
                                </aspxform:XDropDownList>
                                </div>
                        
                            <div class="col-2 ContentB" id="date3">
                            <aspxform:XLabel ID="XLabel2" runat="server" Text="到"><%=PageLangs.Get("EForm012_CheckItemMark", "到")%></aspxform:XLabel>
                                <aspxform:XDropDownList ID="ddlUseTimeE" runat="server">
                                    <asp:ListItem Value="08:00" >08:00</asp:ListItem>
                                    <asp:ListItem Value="08:30">08:30</asp:ListItem>
                                    <asp:ListItem Value="09:00" >09:00</asp:ListItem>
                                    <asp:ListItem Value="09:30" >09:30</asp:ListItem>
                                    <asp:ListItem Value="10:00" >10:00</asp:ListItem>
                                    <asp:ListItem Value="10:30" >10:30</asp:ListItem>
                                    <asp:ListItem Value="11:00" >11:00</asp:ListItem>
                                    <asp:ListItem Value="11:30" >11:30</asp:ListItem>
                                    <asp:ListItem Value="12:00" >12:00</asp:ListItem>
                                    <asp:ListItem Value="12:30" >12:30</asp:ListItem>
                                    <asp:ListItem Value="13:00" >13:00</asp:ListItem>
                                    <asp:ListItem Value="13:30" >13:30</asp:ListItem>
                                    <asp:ListItem Value="14:00" >14:00</asp:ListItem>
                                    <asp:ListItem Value="14:30" >14:30</asp:ListItem>
                                    <asp:ListItem Value="15:00" >15:00</asp:ListItem>
                                    <asp:ListItem Value="15:30" >15:30</asp:ListItem>
                                    <asp:ListItem Value="16:00" >16:00</asp:ListItem>
                                    <asp:ListItem Value="16:30" >16:30</asp:ListItem>
                                    <asp:ListItem Value="17:00" >17:00</asp:ListItem>
                                    <asp:ListItem Value="17:30" >17:30</asp:ListItem>
                                    <asp:ListItem Value="18:00" >18:00</asp:ListItem>
                                    <asp:ListItem Value="18:30" >18:30</asp:ListItem>
                                    <asp:ListItem Value="19:00" >19:00</asp:ListItem>
                                    <asp:ListItem Value="19:30" >19:30</asp:ListItem>
                                    <asp:ListItem Value="20:00" >20:00</asp:ListItem>
                                    <asp:ListItem Value="20:30" >20:30</asp:ListItem>
                                    <asp:ListItem Value="21:00" >21:00</asp:ListItem>
                                    <asp:ListItem Value="21:30" >21:30</asp:ListItem>
                                </aspxform:XDropDownList>
                                </div>



                        </div>
                    </div>

                    <%--<div class="row TBborder" id="div_Tempparking">
     
                        <div class="row TBborder" id="divTempDate">
                            <div class="col-2 Title bg-gray">
                                <%=PageLangs.Get("EForm112_MailNumber", "需求日期")%>
                            </div>
                            <div class="col-3 ContentA AlignL" id="date1">
                                <aspxform:XDateTimePicker ID="dptUseTimeS" runat="server" BorderColor="#DCDCDC" BorderWidth="1" />
                                <aspxform:XLabel ID="XLabel1" runat="server" Text="自"><%=PageLangs.Get("EForm012_CheckItemMark", "自")%></aspxform:XLabel>

                            </div>

                            <div class="col-2 ContentB" id="date2">
                                <aspxform:XDropDownList ID="ddlUseTimeS" runat="server">
                                    <asp:ListItem Value="08:00" >08:00</asp:ListItem>
                                    <asp:ListItem Value="08:30">08:30</asp:ListItem>
                                    <asp:ListItem Value="09:00" >09:00</asp:ListItem>
                                    <asp:ListItem Value="09:30" >09:30</asp:ListItem>
                                    <asp:ListItem Value="10:00" >10:00</asp:ListItem>
                                    <asp:ListItem Value="10:30" >10:30</asp:ListItem>
                                    <asp:ListItem Value="11:00" >11:00</asp:ListItem>
                                    <asp:ListItem Value="11:30" >11:30</asp:ListItem>
                                    <asp:ListItem Value="12:00" >12:00</asp:ListItem>
                                    <asp:ListItem Value="12:30" >12:30</asp:ListItem>
                                    <asp:ListItem Value="13:00" >13:00</asp:ListItem>
                                    <asp:ListItem Value="13:30" >13:30</asp:ListItem>
                                    <asp:ListItem Value="14:00" >14:00</asp:ListItem>
                                    <asp:ListItem Value="14:30" >14:30</asp:ListItem>
                                    <asp:ListItem Value="15:00" >15:00</asp:ListItem>
                                    <asp:ListItem Value="15:30" >15:30</asp:ListItem>
                                    <asp:ListItem Value="16:00" >16:00</asp:ListItem>
                                    <asp:ListItem Value="16:30" >16:30</asp:ListItem>
                                    <asp:ListItem Value="17:00" >17:00</asp:ListItem>
                                    <asp:ListItem Value="17:30" >17:30</asp:ListItem>
                                    <asp:ListItem Value="18:00" >18:00</asp:ListItem>
                                    <asp:ListItem Value="18:30" >18:30</asp:ListItem>
                                    <asp:ListItem Value="19:00" >19:00</asp:ListItem>
                                    <asp:ListItem Value="19:30" >19:30</asp:ListItem>
                                    <asp:ListItem Value="20:00" >20:00</asp:ListItem>
                                    <asp:ListItem Value="20:30" >20:30</asp:ListItem>
                                    <asp:ListItem Value="21:00" >21:00</asp:ListItem>
                                    <asp:ListItem Value="21:30" >21:30</asp:ListItem>
                                </aspxform:XDropDownList>
                                <aspxform:XLabel ID="XLabel2" runat="server" Text="到"><%=PageLangs.Get("EForm012_CheckItemMark", "到")%></aspxform:XLabel>
                                </div>
                        
                            <div class="col-2 ContentB" id="date3">
                                <aspxform:XDropDownList ID="ddlUseTimeE" runat="server">
                                    <asp:ListItem Value="08:00" >08:00</asp:ListItem>
                                    <asp:ListItem Value="08:30">08:30</asp:ListItem>
                                    <asp:ListItem Value="09:00" >09:00</asp:ListItem>
                                    <asp:ListItem Value="09:30" >09:30</asp:ListItem>
                                    <asp:ListItem Value="10:00" >10:00</asp:ListItem>
                                    <asp:ListItem Value="10:30" >10:30</asp:ListItem>
                                    <asp:ListItem Value="11:00" >11:00</asp:ListItem>
                                    <asp:ListItem Value="11:30" >11:30</asp:ListItem>
                                    <asp:ListItem Value="12:00" >12:00</asp:ListItem>
                                    <asp:ListItem Value="12:30" >12:30</asp:ListItem>
                                    <asp:ListItem Value="13:00" >13:00</asp:ListItem>
                                    <asp:ListItem Value="13:30" >13:30</asp:ListItem>
                                    <asp:ListItem Value="14:00" >14:00</asp:ListItem>
                                    <asp:ListItem Value="14:30" >14:30</asp:ListItem>
                                    <asp:ListItem Value="15:00" >15:00</asp:ListItem>
                                    <asp:ListItem Value="15:30" >15:30</asp:ListItem>
                                    <asp:ListItem Value="16:00" >16:00</asp:ListItem>
                                    <asp:ListItem Value="16:30" >16:30</asp:ListItem>
                                    <asp:ListItem Value="17:00" >17:00</asp:ListItem>
                                    <asp:ListItem Value="17:30" >17:30</asp:ListItem>
                                    <asp:ListItem Value="18:00" >18:00</asp:ListItem>
                                    <asp:ListItem Value="18:30" >18:30</asp:ListItem>
                                    <asp:ListItem Value="19:00" >19:00</asp:ListItem>
                                    <asp:ListItem Value="19:30" >19:30</asp:ListItem>
                                    <asp:ListItem Value="20:00" >20:00</asp:ListItem>
                                    <asp:ListItem Value="20:30" >20:30</asp:ListItem>
                                    <asp:ListItem Value="21:00" >21:00</asp:ListItem>
                                    <asp:ListItem Value="21:30" >21:30</asp:ListItem>
                                </aspxform:XDropDownList>
                                </div>
                        </div>
                    </div>--%>

                    <div class="not007" id="ParkingRemark">
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm112_caption", "說明：")%>
                        </h2>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_caption_1", "1、免費提供：")%>
                        </p>
                        <ul class="ListText font-red" style="color:#831E16">
                         <li><%=PageLangs.Get("EForm112_caption_1", "1.1.汽車停車位：")%></li>
                        <li>&nbsp;&nbsp; <%=PageLangs.Get("EForm112_caption", "1.1.1.本公司所屬業務用公務車。")%></li>
                        <li>&nbsp;&nbsp; <%=PageLangs.Get("EForm112_caption", "1.1.2.總公司上班之業務及工程同仁（含主管）。")%></li>
                        <li>&nbsp;&nbsp; <%=PageLangs.Get("EForm112_caption", "1.1.3.駐外協理級以上之業務主管。")%></li>
                        <li>&nbsp;&nbsp; <%=PageLangs.Get("EForm112_caption", "1.1.4.總公司上班之七職等（含）以上幕僚主管。")%></li>
                         <li><%=PageLangs.Get("EForm112_caption", "1.2.機車停車位：")%></li>
                        <li>&nbsp;&nbsp; <%=PageLangs.Get("EForm112_caption", "1.2.1.總公司上班之所有員工均可提出申請。")%></li>
                        
                        </ul>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_caption_2", "2、收費提供：")%>
                        </p>
                        <ul class="ListText font-red" style="color:#831E16">
                         <li><%=PageLangs.Get("EForm112_caption", "2.1.不符上述免費停放之條件但有車位需求者，得依規定提出租用申請，車位不足時採抽籤方式決定，每月酌收NT$1,000元。")%></li>
                         <li><%=PageLangs.Get("EForm112_caption", "2.2.收費停車位申請時間：")%></li>
                            <li>&nbsp;&nbsp; <%=PageLangs.Get("EForm112_caption", "上半年: 每年12月1日~20日，使用期間：1月~6月")%></li>
                            <li>&nbsp;&nbsp; <%=PageLangs.Get("EForm112_caption", "下半年: 每年6月1日~20日，使用期間：7月~12月")%></li>
                         <li><%=PageLangs.Get("EForm112_caption_2", "2.3.申請人須以申請單上之車牌號碼停入所屬停車位(特殊狀況請先通知行政總務，請警衛放行)")%></li>
                        </ul>

                    </div>


                    <div class="not007" id="TempRemark">
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm112_caption", "說明：")%>
                        </h2>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_caption_1", "1、如有車位需求,請同仁提早申請!")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_caption_2", "2、申請時請務必填寫:日期,時間,車號及訪客姓名或公司名。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_caption_2", "3、來賓訪客(含同仁)車輛進入地下室時,請與車道警衛換證。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_caption_2", "4、車輛進出停車場時,請減速慢行並開大燈,以利安全!")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_caption_2", "5、申請流程:發起人→管理者→管理者主管→發起人歸檔")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm112_caption_2", "6、取消流程:發起人→管理者→管理者主管→發起人退件(說明原因)→管理者→發起人歸檔")%>
                        </p>
                        
                    </div>
                    <div class="mt-4">
                    <!-- 各表單內容 -->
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
                <input type="hidden" id="hfJsonFormData" runat="server">
                 <input type="hidden" id="hfBpStation" runat="server">
                <input type="hidden" id="Hidden1" runat="server">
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
        
    </form>
    <script type="text/javascript">
        $(document).ready(function () {
            //必填欄位
            validateMsg = {
                txtFormNameValue: '<%= PageLangs.Get("eform054_validate_FormName","停車位(台北汽車臨停)申請單") %>',
                txtFormName1Value: '<%= PageLangs.Get("eform054_validate_FormNam1","停車位申請單") %>',
                txtFormName2Value: '<%= PageLangs.Get("eform054_validate_FormNam2","台北汽車臨停申請單") %>',
                ddlAnnounceRangeValue: '<%= PageLangs.Get("eform054_validate_FormNam2","請選擇申請種類") %>',
                rblCarClassValue: '<%= PageLangs.Get("eform054_validate_FormNam2","請選擇車輛類別") %>',
                txtCarTypeValue: '<%= PageLangs.Get("eform054_validate_FormNam2","請填寫車輛型式") %>',
                

                <%--dtpDutyDateValue: '<%= PageLangs.Get("eform012_validate_dtpDutyDate","請選擇值星日期") %>',
                ddlDutyAreaValue: '<%= PageLangs.Get("eform012_validate_ddlDutyArea","請選擇區域") %>',
                atcODValue: '<%= PageLangs.Get("eform006_validate_OD","請選擇值星主管") %>',--%>
            };

           
        });

    </script>
    <script src="../../scripts/eForm/eform054.js?20230207001"></script>
</body>
</html>
