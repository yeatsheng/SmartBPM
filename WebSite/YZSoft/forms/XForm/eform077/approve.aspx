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
        var masterTable = "FRM077";
        var d1Table = "FRM077_D1";
        var formData = GetFormData<Form077Data>();
        uceFormHeader.FormName = PageLangs.Get("eform077_FormName", "返國述職申請單");
        
        var cocode = formData.APP_EFORM_COMMON.Cocode;
        if (cocode== "Z")
        {
            uceFormHeader.FormName = PageLangs.Get("eform077_FormName2", "返鄉述職申請單");
        }

        lblTitle1.Text = PageLangs.Get("eform077_AirTicket", "機票相關資料");
        lblTitle1_1.InnerText = PageLangs.Get("eform077_ScheduledDate", "預定日期");
        lblTitle1_2.InnerText = PageLangs.Get("eform077_ScheduledTime", "預定時間");
        lblTo.Text = lblTo2.Text = PageLangs.Get("eform077_To", "至");

        lblTitle2.Text = PageLangs.Get("eform077_Book_A_Trip", "預定行程");
        lblTitle2_1.InnerText = PageLangs.Get("eform077_Date", "日期");
        lblTitle2_2.InnerText = PageLangs.Get("eform077_Visiting_Customer_Name", "拜訪客戶名稱");
        lblTitle2_3.InnerText = PageLangs.Get("eform077_Contact_Number", "聯絡電話");

         lblSbookingDate.XDataBind = lblSbookingDate.GetBPMBindingString(masterTable);
         lblEbookingDate.XDataBind = lblEbookingDate.GetBPMBindingString(masterTable);
        lblSbookingtime.XDataBind = lblSbookingtime.GetBPMBindingString(masterTable);
        lblEbookingtime.XDataBind = lblEbookingtime.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        lblScheduleDate.XDataBind = lblScheduleDate.GetBPMBindingString(d1Table);
        lblVisitor.XDataBind = lblVisitor.GetBPMBindingString(d1Table);
        lblTelephone.XDataBind = lblTelephone.GetBPMBindingString(d1Table);
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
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
    <script src="../../scripts/eForm/eform077.js?20231222"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <HEADER class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </HEADER>
            <SECTION class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="C"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <div class="row TBborder mt-4">
                        <div class="col-12 Title bg-gray fw-bold">
                            <aspxform:XLabel ID="lblTitle1" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblTitle1_1" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblSbookingDate" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblTo" runat="server"></aspxform:XLabel>
                           <aspxform:XLabel ID="lblEbookingDate" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <label id="lblTitle1_2" runat="server" />

                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblSbookingtime" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblTo2" runat="server"></aspxform:XLabel>
                             <aspxform:XLabel ID="lblEbookingtime" runat="server"></aspxform:XLabel>

                        </div>
                    </div>



                    <div class="row TBborder mt-4">
                        <div class="col-12 Title bg-gray fw-bold">
                            <aspxform:XLabel ID="lblTitle2" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <table id="tableD1" runat="server" class="table table-bordered">
                        <thead class="table-secondary">
                            <tr>
                                
                                <th class="TBborder bg-gray align-middle" id="lblTitle2_1" runat="server" />
                                <th class="TBborder bg-gray align-middle" id="lblTitle2_2" runat="server" />
                                <th class="TBborder bg-gray align-middle" id="lblTitle2_3" runat="server" />
                                

                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                               
                                <td class="TBborder col-2">
                                    <div class="Title RowStyle">
                                        <aspxform:XLabel ID="lblScheduleDate" runat="server"></aspxform:XLabel>
                                      
                                    </div>
                                </td>
                                <td class="TBborder  align-middle">
                                    <div class="Title RowStyle justify-content-start">
                                        <aspxform:XLabel ID="lblVisitor" runat="server"></aspxform:XLabel>
                                       
                                    </div>
                                </td>
                                <td class="TBborder col-3  align-middle">
                                    <div class="Title RowStyle justify-content-start">
                                         <aspxform:XLabel ID="lblTelephone" runat="server"></aspxform:XLabel>
                                       
                                    </div>
                                </td>

                               
                            </tr>
                        </tbody>
                      
                    </table>




                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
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
		};

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return approveDoTransaction(data);
		};
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApproveShowUI();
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
        </script>
    </form>
</body>
</html>
