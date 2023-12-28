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
        var cocode = LoginUser.CoCode;
        uceFormHeader.FormName = PageLangs.Get("eform077_FormName" + cocode, PageLangs.Get("eform077_FormName", "返國述職申請單"));
        lblTitle1.Text= PageLangs.Get("eform077_AirTicket", "機票相關資料");
        lblTitle1_1.InnerText= PageLangs.Get("eform077_ScheduledDate", "預定日期");
        lblTitle1_2.InnerText= PageLangs.Get("eform077_ScheduledTime", "預定時間");
        lblTo.Text= lblTo2.Text= PageLangs.Get("eform077_To", "至");

        lblTitle2.Text= PageLangs.Get("eform077_Book_A_Trip", "預定行程");
        lblTitle2_1.InnerText= PageLangs.Get("eform077_Date", "日期");
        lblTitle2_2.InnerText= PageLangs.Get("eform077_Visiting_Customer_Name", "拜訪客戶名稱");
        lblTitle2_3.InnerText= PageLangs.Get("eform077_Contact_Number", "聯絡電話");
        btnAdd.InnerText = PageLangs.Get("eform077_Add_new_items", "新增行程");

        dtpSbookingDate.XDataBind = dtpSbookingDate.GetBPMBindingString(masterTable);
        dtpEbookingDate.XDataBind = dtpEbookingDate.GetBPMBindingString(masterTable);

        hidSbookingtime.XDataBind = hidSbookingtime.GetBPMBindingString(masterTable);
        hidEbookingtime.XDataBind = hidEbookingtime.GetBPMBindingString(masterTable);

        tableD1.SetGridAttr(d1Table);
        dptScheduleDate.XDataBind = dptScheduleDate.GetBPMBindingString(d1Table);
        txtVisitor.XDataBind = txtVisitor.GetBPMBindingString(d1Table);
        txtTelephone.XDataBind = txtTelephone.GetBPMBindingString(d1Table);
        txt2SbookingtimeH.Items.Add(new ListItem("",""));
        txt2EbookingtimeH.Items.Add(new ListItem("",""));
        txt2SbookingtimeM.Items.Add(new ListItem("",""));
        txt2EbookingtimeM.Items.Add(new ListItem("",""));
        for(int i = 0; i < 24; i++)
        {
            txt2SbookingtimeH.Items.Add(new ListItem(i.ToString("00"),i.ToString()));
            txt2EbookingtimeH.Items.Add(new ListItem(i.ToString("00"),i.ToString()));
        }
        for(int i = 0; i < 12; i++)
        {
            txt2SbookingtimeM.Items.Add(new ListItem((i*5).ToString("00"),(i*5).ToString()));
            txt2EbookingtimeM.Items.Add(new ListItem((i*5).ToString("00"),(i*5).ToString()));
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
    <script src="../../scripts/eForm/eform077.js?2023122622222232233232"></script>
     <style>
     .w-10 {
             width: 11.6% !important;
           }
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
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="C"></uc3:uceFormApplyInfoHR>
                    <!-- 各表單內容 -->
                    <div class="row TBborder mt-4">
                        <div class="col-12 Title bg-gray fw-bold">
                             <aspxform:XLabel ID="lblTitle1" runat="server"></aspxform:XLabel>
                        </div>
                      </div>
                     <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                             <label  ID="lblTitle1_1" runat="server"/>
                           
                         </div>
                         <div class="col-10 ContentB">
                            <aspxform:XDateTimePicker ID="dtpSbookingDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                             <aspxform:XLabel ID="lblTo" runat="server"></aspxform:XLabel>
                            <aspxform:XDateTimePicker ID="dtpEbookingDate" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                         </div>
                     </div>
                     <div class="row TBborder">
                         <div class="col-2 Title bg-gray">
                             <span class="font-red">*</span>
                             <label  ID="lblTitle1_2" runat="server"/>
                            
                         </div>
                         <div class="col-10 ContentB align-middle">

                              <aspxform:XDropDownList ID="txt2SbookingtimeH" runat="server" CssClass="w-10"/>
                              <aspxform:XLabel ID="XLabel1" runat="server">：</aspxform:XLabel>
                              <aspxform:XDropDownList ID="txt2SbookingtimeM" runat="server" CssClass="w-10"/>
                              <aspxform:XLabel ID="lblTo2" runat="server"></aspxform:XLabel>
                              <aspxform:XDropDownList ID="txt2EbookingtimeH" runat="server" CssClass="w-10"/>
                              <aspxform:XLabel ID="XLabel2" runat="server">：</aspxform:XLabel>
                              <aspxform:XDropDownList ID="txt2EbookingtimeM" runat="server" CssClass="w-10"/>


                            <%-- <input type="time" id="txt2Sbookingtime" class="form-control" style="width:145px;height:auto" onchange="TimeChange(this,1)">
                          
                              <input type="time" id="txt2Ebookingtime" class="form-control" style="width:145px;height:auto" onchange="TimeChange(this,2)">--%>

                             <aspxform:XTextBox ID="hidSbookingtime" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
                             <aspxform:XTextBox ID="hidEbookingtime" runat="server" HiddenInput="true" CssClass="d-none"></aspxform:XTextBox>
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
                                <th class="TBborder align-middle" style="display:none;width:5%"/>
                                <th class="TBborder bg-gray align-middle"  id="lblTitle2_1" runat="server"/>
                                <th class="TBborder bg-gray align-middle"  id="lblTitle2_2" runat="server"/>
                                <th class="TBborder bg-gray align-middle"  id="lblTitle2_3" runat="server"/>
                                <th class="TBborder bg-gray"  style="display:none;width:5%" id="DelD1ItemTitle" runat="server"/>
                             
                               </tr>
                            </thead>
                            <tbody>
                                <tr>
                                     <td class="Tb-middle TBborder" style="display:none">
                                         <div>
                                             <aspxform:XGridLineNo ID="gnoD1" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%' ></aspxform:XGridLineNo>
                                         </div>
                                     </td>
                                 <td class="TBborder col-2">
                                     <div class="Title RowStyle">
                                         <aspxform:XDateTimePicker ID="dptScheduleDate" CssClass="w-100" runat="server" BorderColor="#DCDCDC" BorderWidth="1"  />
                                     </div>
                                 </td>
                                 <td class="TBborder">
                                     <div class="Title RowStyle">
                                         <aspxform:XTextBox ID="txtVisitor" CssClass="w-100" runat="server" BorderColor="#DCDCDC" BorderWidth="1"/>
                                     </div>
                                 </td>
                                <td class="TBborder col-3">
                                    <div class="Title RowStyle">
                                        <aspxform:XTextBox ID="txtTelephone" CssClass="w-100" runat="server" BorderColor="#DCDCDC" BorderWidth="1"/>
                                    </div>
                                </td>

                                <td name="DelD1Item" class="TBborder align-middle" style="display:none">
                                     <button id="btnDel" runat="server" type="button" class="btn btn-link" onclick="delD1Row(this);">
                                          <img src="../../images/eform/trash.gif" style="border-width: 0px;">
                                     </button>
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
            return applyDoTransaction(data);
		}

		TOPCO.FnBeforeSubmit = function (data) {
			//送件前事件
            return applyDoTransaction(data);
		}
		
		TOPCO.FnsReady.push(function () {
			//表單載入後事件
            ApplyShowUI();
            TOPCO.lockRejectForm();
        });
            validateMsg = {
               NoDateValue: '<%= PageLangs.Get("eform077_Validate_BookingDate","預定日期為必填！") %>',
               NoTimeValue: '<%= PageLangs.Get("eform077_Validate_BookingTime","預定時間為必填！") %>',
               SbookingDateLateValue: '<%= PageLangs.Get("eform077_validate_SbookingDateLateValue","預定啟程日期不可晚於預定回程日期！") %>',
               NoScheduleDateValue: '<%= PageLangs.Get("eform077_validate_NoScheduleDateValue","請填寫預定行程日期！") %>',               
               NoDataValue: '<%= PageLangs.Get("eform077_validate_NoDataValue","請填寫客戶名稱或聯絡電話！") %>',
               ScheduleDateOverDateValue: '<%= PageLangs.Get("eform077_validate_ScheduleDateOverDateValue","預定行程日期需介於預定日期內！") %>',
                TimeLateValue: '<%= PageLangs.Get("eform077_validate_TimeLateValue","預定日期為同一日時，啟程時間不可大於等於回程時間！") %>',

           };
        </script>
    </form>
</body>
</html>
