<%@ Page Language="C#" Inherits="BaseForm" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormHeader.ascx" TagName="uceFormHeader" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApplyInfoHR.ascx" TagName="uceFormApplyInfoHR" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcFlowMetro.ascx" TagName="ucFlowMetro" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormApply.ascx" TagName="uceFormApply" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/Loading.ascx" TagName="loading" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcSelectCoSign.ascx" TagName="ucSelectCoSign" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcUsereFormHistory.ascx" TagName="ucUsereFormHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormFileUpload.ascx" TagName="uceFormFileUpload" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/eform001/ucUsereFormHistory028.ascx" TagPrefix="uc3" TagName="ucUsereFormHistory028" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<script runat="server">

    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM001";
        var srv = new FRM001Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_001", "出差報告書");
        Title = formName;
        uceFormHeader.FormName = formName;
        // 多國語處理
        InitializeLang();

        #region BPM綁定主表資料欄位
        //chkCheckItem1.XDataBind = chkCheckItem1.GetBPMBindingString(masterTable);
        //lblSBuisnessTripDate.XDataBind = lblSBuisnessTripDate.GetBPMBindingString(masterTable);
        //lblEBuisnessTripDate.XDataBind = lblEBuisnessTripDate.GetBPMBindingString(masterTable);
        hidArea.XDataBind = hidArea.GetBPMBindingString(masterTable);
        rblAreaId.XDataBind = rblAreaId.GetBPMBindingString(masterTable);
        lblBuisnessTripLocation.XDataBind = lblBuisnessTripLocation.GetBPMBindingString(masterTable);
        lblBuisnessTripPurpose.XDataBind = lblBuisnessTripPurpose.GetBPMBindingString(masterTable);
        lblVisitCompany.XDataBind = lblVisitCompany.GetBPMBindingString(masterTable);
        lblVisitCustomer.XDataBind = lblVisitCustomer.GetBPMBindingString(masterTable);
        lblBuisnessTripList.XDataBind = lblBuisnessTripList.GetBPMBindingString(masterTable);

        hidSBuisnessTripDate.XDataBind = hidSBuisnessTripDate.GetBPMBindingString(masterTable);
        //hidSBuisnessTripDate.HiddenExpress = string.Format("javascript('genSBuisnessTripDate',{0})", hidSBuisnessTripDate.XDataBind);
        hidEBuisnessTripDate.XDataBind = hidEBuisnessTripDate.GetBPMBindingString(masterTable);
        hidEBuisnessTripDate.HiddenExpress = string.Format("javascript('genBuisnessTripDate',{0})", hidEBuisnessTripDate.XDataBind);

        #endregion


    }

    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        //foreach (ListItem listItem in ddlApplicationType.Items)//dropdownlist申請種類
        //{
        //    listItem.Text = PageLangs.Get(string.Format("eform054_ApplicationType_{0}", listItem.Value), listItem.Text);
        //}


    }


</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("EFormName_001", "出差報告書")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>

    <style>
 /*       #lblBuisnessTripList {
    text-align: left;
}*/

        </style>
</head>
    
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <br />
                    <%--<aspxform:XCheckBox ID="chkCheckItem1" runat="server" class="form-check-input" Checked="true" type="checkbox" checkedValue="1" Text="附加出差申請單(註：附加出差申請單將帶入出差申請日期)" />
                    <uc3:ucUsereFormHistory028 ID="ucUsereFormHistory028" runat="server" OnClientSelectedValueChanged="UsereFormHistory028OnChange"></uc3:ucUsereFormHistory028>--%>
                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm001_CarClass", "出差時間：")%>
                        </div>
                        <div class="col-10 ContentB" >
                            <aspxform:XTextBox ID="hidSBuisnessTripDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidEBuisnessTripDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm001_CarClass", "出差地區：")%>
                        </div>
                        <div class="col-4 ContentA AlignL"> 
                            <div class="col-4 ContentA AlignL"> 
                            <aspxform:XTextBox ID="hidArea" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XRadioButtonList ID="rblAreaId" runat="server" Enabled="false" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" id="rblAreaId_1" type="radio" name="CarClassOptions" Text="國內" Selected="True"></asp:ListItem>
                                <asp:ListItem Value="2" id="rblAreaId_2" type="radio" name="CarClassOptions" Text="國外"></asp:ListItem>
                            </aspxform:XRadioButtonList>
                        </div>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm001_CarType", "出差地點：")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblBuisnessTripLocation" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm001_CarType", "出差目的：")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblBuisnessTripPurpose" runat="server"></aspxform:XLabel>
                        </div>
                    </div>


                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("RequiredDate", "拜訪公司：")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblVisitCompany" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm001_CarportType", "拜訪對象")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <aspxform:XLabel ID="lblVisitCustomer" runat="server"></aspxform:XLabel>
                        </div>

                    </div>
                    <h2 class="SubTitle"><%=PageLangs.Get("EForm001_CarportType", "出差內容說明及建議事項")%></h2>
                    <div class="col-12 ContentB">
                        <aspxform:XLabel ID="lblBuisnessTripList" runat="server" ></aspxform:XLabel>
                        </div>
                    

                    <div class="not007">
                        <h2 class="SubTitle" style="color: #831E16"><%=PageLangs.Get("EForm001_caption", "備註")%>
                        </h2>
                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm054_caption_1", "1、國外出差者需於回國後一週內提出此報告書。")%>
                        </p>

                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm054_caption_9", "2、需經部門主管，事業處主管簽核後，呈總經理核閱。")%>
                        </p>

                        <p class="ListText font-red" style="color: #831E16">
                            <%=PageLangs.Get("EForm054_caption_9", "3、檢附出差報告與出差憑證申報費用，送至財會處審核。")%>
                        </p>
                    </div>


                    <div class="mt-4">
                        <!-- 各表單內容 -->
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" HasOption="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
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


            };


        });

    </script>
    <script src="../../scripts/eForm/eform001.js?20230705004"></script>
</body>
</html>
