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
        var masterTable = "FRM204";
        var srv = new FRM204Service(_dbSrv);
        var formName = PageLangs.Get("EFormName_204", "特休結清確認書");
        Title = formName;
        uceFormHeader.FormName = formName;
        var cocode = LoginUser.CoCode;
        hfLoginUserCocode.Value = cocode;
        var LoginUserID = LoginUser.UserID;
        hfLoginUserID.Value = LoginUserID;

        #region BPM綁定主表資料欄位
        rblSpecialLeaveIsDeferral.XDataBind = rblSpecialLeaveIsDeferral.GetBPMBindingString(masterTable);
        hidSpecialLeaveStartDate.XDataBind = lblSpecialLeaveStartDate.GetBPMBindingString(masterTable);
        hidSpecialLeaveEndDate.XDataBind   = lblSpecialLeaveEndDate.GetBPMBindingString(masterTable);
        txtSpecialLeaveHour.XDataBind = txtSpecialLeaveHour.GetBPMBindingString(masterTable);
        lblSpecialLeaveStartDate.HiddenExpress = string.Format("javascript('GetEffectDate',{0})", hidSpecialLeaveStartDate.XDataBind);
        lblSpecialLeaveEndDate.HiddenExpress = string.Format("javascript('GetEffectDate',{0})", hidSpecialLeaveEndDate.XDataBind);
        #endregion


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
    <script src="../../scripts/eForm/Base.min.js?20220624003"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>

    <script src="../../scripts/eForm/eform204.js?20250416023"></script>
        <style>
.dynamic-width {
    min-width: 100px;
    max-width: none;          /* 不限制最大寬度 */
    white-space: normal;      /* 允許換行 */
    overflow: visible;        /* 顯示全部內容 */
    text-overflow: initial;   /* 取消省略號 */
    white-space: normal;
    word-break: break-word;
    overflow-wrap: break-word;

}

</style>
</head>
<body id="table1">
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
               <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="A"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div id="error-msg"></div>

                        <div class="row TBborder">
                            <div class="col-2 Title bg-gray">
                                <span class="font-red">*</span>
                                <%=PageLangs.Get("EForm204_SpecialLeave", "剩餘特休處理方式")%>
                            </div>
                            <div class="col-10 ContentA AlignL">
                                <aspxform:XRadioButtonList ID="rblSpecialLeaveIsDeferral" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                    <asp:ListItem Value="0" id="rblSpecialLeaveIsDeferral_1" type="radio" name="SpecialLeaveIsDeferralOptions" Text="結清換薪" ></asp:ListItem>
                                    <asp:ListItem Value="1" id="rblSpecialLeaveIsDeferral_2" type="radio" name="SpecialLeaveIsDeferralOptions" Text="遞延" ></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            </div>
                        </div>
     


                    <div class="row TBborder" >
                        <div class="col-2 Title bg-gray" id="ParkingCarNo">
                            <%=PageLangs.Get("EForm204_SpecialLeaveRange", "可修期間")%>
                        </div>
                        <div class="col-4 ContentA AlignL" >
                            <aspxform:XLabel ID="lblSpecialLeaveStartDate" runat="server"></aspxform:XLabel>
                            <%=PageLangs.Get("EForm204_To", "至")%>
                            <aspxform:XLabel ID="lblSpecialLeaveEndDate" runat="server"></aspxform:XLabel>
<aspxform:XTextBox ID="hidSpecialLeaveStartDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
<aspxform:XTextBox ID="hidSpecialLeaveEndDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
     
                        </div>
                        <div class="col-2 Title bg-gray" >	
                            <%=PageLangs.Get("EForm204_Hour", "特休時數")%>
                        </div>
                        <div class="col-4 ContentA AlignL" >
                            <aspxform:XTextBox ID="txtSpecialLeaveHour" runat="server" CssClass="w-100" ReadOnly="true"></aspxform:XTextBox>
                        </div>
             
                    </div>
     

                    </br>
                    <div class="not007" id="div_DesignRemarkA" >
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm204_caption_1", "1、特休結清換薪或遞延均依照實際到職日結算，表單特休時數僅為現況參考。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm204_caption_2", "2、自2018年3月1日後產生之特別休假日，於年度終結未休之日數，得申請遞延至次一年度。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm204_caption_3", "3、於同仁特別休假日屆期前三十日，系統會自動發起『特休結清確認書』至EIP收件匣，供同仁選擇特休處理方式，選擇『結清換薪』會結清發給工資; 選擇『遞延』可申請遞延至次一年度。")%>
                        </p>
                            <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm204_caption_4", "4、遞延之特休假應優先補休，於次一年度終結仍未休之日數，將進行結清發給工資。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm204_caption_5", "5、特休結清確認書自發送日起二十日內若未回覆，系統將進行表單回收，並結算剩餘特別休假時數發放工資。")%>
                        </p>
                    </div>

                    <div class="mt-4">
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                        </div>
                </div>
            </SECTION>
            <FOOTER>
            </FOOTER>
            <div>
                <input type="hidden" id="hfLoginUserCocode" runat="server">
                <input type="hidden" id="hfLoginUserID" runat="server">
                <input type="hidden" id="hfJsonFormData" runat="server">
                 <input type="hidden" id="hfBpStation" runat="server">
                <input type="hidden" id="hfFolio" runat="server">
                <input type="hidden" id="hfATCDutyScript" runat="server">
                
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
        
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
			//暫存前事件
            return approveDoTransaction(data);
		};

        TOPCO.FnBeforeSubmit = function (data) {
		//送件前事件
            debugger;
            var bpStation = $("#hfBpStation").val();
            if (agent.StepName.split('-')[0] === 'FINISH') {
                saveSpecialLeaveParam(data);
            }
            
            

            return approveDoTransaction(data);
            
		};
		
        TOPCO.FnsReady.push(function () {
                debugger;
			//表單載入後事件
            var bpStation = $("#hfBpStation").val();
            

        });
		TOPCO.FnAfterPost = function (data) {
			//送件提交後事件       
            debugger;
            
        };
		TOPCO.FnAfterRecedeApply = function (data) {
			//退件給申請人事件  
		};	
		TOPCO.FnAfterRecedeOther = function (data) {
			//退件給非申請人事件
		};
        </script>
    </form>

    <script type="text/javascript">
        $(document).ready(function () {

            //必填欄位
<%--            validateMsg = {
                txtYMValue: '<%= PageLangs.Get("eform204_YMValue","計算年月必填") %>',
                txtYMERROR: '<%= PageLangs.Get("eform204_txtYMERROR","請輸入有效的YYYYMM格式") %>',
            };--%>
        });

        

    </script>
</body>
</html>
