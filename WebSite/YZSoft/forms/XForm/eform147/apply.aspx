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
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<script runat="server">
    private string cocode;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM147";
        var d1Table = "FRM147_D1";

        var srv = new FRM147Service(_dbSrv);
        uceFormHeader.FormName = PageLangs.Get("eform147_FormName", "行銷設計攝影需求申請單");
        var bpStation = GetBPstation();
        hidBpStation.Value = bpStation;
        cocode = LoginUser.CoCode;

        //var UserName = LoginUser.UserName;
        //var UserNo = LoginUser.UserID;
        //var txtProofreader = "";
        //txtProofreader = UserName + "(" + UserNo + ")";

        DateTime today = DateTime.Today;
        int workDaysToAdd = cocode == "J17" ? 6 : 10;
        DateTime estimatedDeadline = CalculateWorkdays(today, workDaysToAdd);
        txtEstimatedDeadline.Text = estimatedDeadline.ToString("yyyy/MM/dd");

        rblFormNeedId.XDataBind = rblFormNeedId.GetBPMBindingString(masterTable);//表單需求
        hidFormNeed.XDataBind = hidFormNeed.GetBPMBindingString(masterTable);
        txtEstimatedDeadline.XDataBind = txtEstimatedDeadline.GetBPMBindingString(masterTable);
        txtCaseName.XDataBind = txtCaseName.GetBPMBindingString(masterTable);//案件名稱
        ddlFormNeed.XDataBind = ddlFormNeed.GetBPMBindingString(masterTable);//類別
        hidFormNeedId.XDataBind = hidFormNeedId.GetBPMBindingString(masterTable);
        txtProofreader.XDataBind = txtProofreader.GetBPMBindingString(masterTable);//校稿人員
        txtOtherDesc.XDataBind = txtOtherDesc.GetBPMBindingString(masterTable);
        chkProvideMaterial.XDataBind = chkProvideMaterial.GetBPMBindingString(masterTable);//已提供素材
        hidPerfBondWarrantyId.XDataBind = hidPerfBondWarrantyId.GetBPMBindingString(masterTable);//已提供素材

        hidFormNeed.HiddenExpress = string.Format("javascript('FormNeedIdValueChange',{0})", rblFormNeedId.XDataBind);
        hidPerfBondWarrantyId.HiddenExpress = string.Format("javascript('PerfBondWarrantyValueChange',{0})", chkProvideMaterial.XDataBind);
        //hidFormNeed.HiddenExpress = string.Format("javascript('setButtonAndRemarks',{0})", rblFormNeedId.XDataBind);

        
        //已提供素材R2
        //chkPerfBondWarranty.DataSource = srv.GetR2ProvideMaterial();
        //chkPerfBondWarranty.DataBind();

        System.Data.DataTable dtCom = srv.GetR2ProvideMaterial();
        chkProvideMaterial.DataSource = dtCom;
        chkProvideMaterial.DataBind();


        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);

        ddlRequiredType.XDataBind = ddlRequiredType.GetBPMBindingString(d1Table);
        txtPlacement.XDataBind = txtPlacement.GetBPMBindingString(d1Table);//d1擺放位置在選擇申請攝影(VAL=2)的時候隱藏
        txtRequiredQty.XDataBind = txtRequiredQty.GetBPMBindingString(d1Table);//數量
        txtRequiredDescription.XDataBind = txtRequiredDescription.GetBPMBindingString(d1Table);//說明/用途/對象

        #endregion

        Bind(srv);
    }
    private void Bind(FRM147Service srv)
    {
        ddlRequiredType.Items.Insert(0, new ListItem("", ""));//下拉選單起始空
        var valww = "1";
        //要去抓取比單需求的值，傳到GetRequirements去撈1或2
        //取得需求明細

        //ddlRequiredType.DataSource = srv.GetRequirements();//明細需求找R3
        ddlRequiredType.DataSource = srv.GetR3TYPE(valww);//明細需求找R3
                                                          //ddlRequiredType.DataSource = DTRequiredType;//明細需求找R3

        ddlRequiredType.DataBind();



        ddlFormNeed.DataSource = srv.GetFormNeed();//類別R1
        ddlFormNeed.DataBind();
        ddlFormNeed.Items.Insert(0, new ListItem("", ""));



    }
    static DateTime CalculateWorkdays(DateTime startDate, int workDays)
    {
        DateTime currentDate = startDate;
        int daysToAdd = 1;
        while (workDays > 0)
        {
            currentDate = currentDate.AddDays(1);
            if (currentDate.DayOfWeek != DayOfWeek.Saturday && currentDate.DayOfWeek != DayOfWeek.Sunday)
            {
                workDays--;
            }
        }
        return currentDate;
    }


</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("eform147_FormName", "新人報到通知單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform147.js?20230804003"></script>
    <style>
        .Title1 {
            background-color: #f0ffff;
        }

        .Title2 {
            background-color: #DAF0F2;
            text-align: left !important;
        }

        .tr-box {
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="false"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="false"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform147_Gender", "表單需求")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="hidFormNeed" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblFormNeedId" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblFormNeedId_1" type="radio" name="FormNeedIdOptions" Text="申請設計" selected="true"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblFormNeedId_2" type="radio" name="FormNeedIdOptions" Text="申請攝影"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform147_HireDate", "預估交稿日期")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtEstimatedDeadline" runat=server ReadOnly="true"></aspxform:XTextBox>

                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform147_EmpNameC", "案件名稱")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtCaseName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform147_CoCode", "類別")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XDropDownList ID="ddlFormNeed" DataValueField="CategoryId" DataTextField="Category" runat="server" CssClass="w-25"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidFormNeedId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform147_CoCode", "校稿人員")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtProofreader" runat="server" ReadOnly="true"></aspxform:XTextBox>

                            <%--<aspxform:XLabel ID="lblApplyEmpName" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblApplyEmpNo_Left" runat="server" Text="("></aspxform:XLabel>
                            <aspxform:XLabel ID="lblApplyEmpNo" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblApplyEmpNo_Right" runat="server" Text=")"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidApplyEmpNo" runat="server" HiddenInput="true" Visible="false"></aspxform:XTextBox>--%>
                        </div>
                    </div>
             

                    <div class="row TBborder" >
                        <div class="col-10 ContentB">
                            <div class="col-2 tr-box" id ="divAddedRevisions" >
                                <button class="btn btn-secondary text-start" runat="server" id="btnAdd" disabled  type="button" onclick="addD1Row();"><%= PageLangs.Get("eform194_AddedRevisions","新增設計需求") %></button>
                            </div>
                                </div>
                     <div class="col-2 tr-box">
                            <div class="col-2 tr-box">
                            </div>
                            <div class="col-2 tr-box">
                                </div>
                            <div class="col-4 tr-box" id ="divimportdRevisions" >
                       
                                </div>
                        </div>
                    </div>
                    <table class="table table-bordered" id="tableD1"  runat="server">
                        <thead class="table-secondary" >
                            <tr>
                                <th class="tg-0pky table-warning" style="padding:10px"><%= PageLangs.Get("eform14_DocSeq","序號") %></th>
                                <th class="tg-0pky table-warning"><%= PageLangs.Get("eform194_ToName","設計") %></th>
                                <th class="tg-0pky table-warning" ><%= PageLangs.Get("eform194_ToName","數量") %></th>
                                <th class="tg-0pky table-secondary"><%= PageLangs.Get("eform194_ToAddress","擺放位置") %></th>
                                <th class="tg-0pky table-danger"><%= PageLangs.Get("eform194_Remark","說明/用途/對象") %></th>
                                
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="xgdDocSeq" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XDropDownList ID="ddlRequiredType" runat="server" class="form-select" aria-label="Default select example" DataTextField="RequiredName" DataValueField="RequiredName"></aspxform:XDropDownList>                               
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtRequiredQty" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtPlacement" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XTextBox ID="txtRequiredDescription" runat="server" BorderColor="#DCDCDC" BorderWidth="1" TextMode="MultiLine"></aspxform:XTextBox>
                                </td>

                                <td class="text-start" style="background-color:white">
                                    <button class="btn btn-secondary" type="button" onclick="delD1Row(this);" ><%=PageLangs.Get("Delete", "刪除") %></button>
                                </td>
                            </tr>
                        </tbody>
                    </table>


                    <br />
                 <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm012_CheckItemTitle", "已提供素材")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XTextBox ID="hidPerfBondWarrantyId" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XCheckBoxList ID="chkProvideMaterial" runat="server" RepeatDirection="Horizontal" DataTextField="ProvideMaterial" DataValueField="ProvideMaterialId" >
                                
                                </aspxform:XCheckBoxList>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm012_remark", "其他說明")%>
                        </div>
                        <div class="col-10 ContentB">
                           <aspxform:XTextBox ID="txtOtherDesc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>

              

              

                    <br />

                    <div class="not007" id="DesignRemark" style="display: none;">
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm054_caption", "設計申請流程說明：")%>
                        </h2>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_1", "1.請申請單位務必提供設計需求Brief作為附件，並主動與設計同仁溝通需求，以利進行設計編排。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_2", "2.表格內容請填寫詳細，如未提供需求Brief、內容素材資訊不完整、不確定執行的案件需求，恕不受理。(請提早規劃、先上簽呈)。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_3", "3.設計確認後如需送印，申請單位需自行進行請採流程。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_4", "4.申請單位提出需求(須經部主管同意)→行銷部確認內容接單委派→設計交稿/校稿→稿件修改(如有需要，最多三校) →定稿完稿→檔案提供申請單位自行送印發包。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_5", "5.每次完稿後，將提供檔案予申請單位，行銷部將定期清理設計素材，請申請單位自行保管檔案，以利往後執行業務使用。行銷部即日起不再提供協尋過往設計稿件與素材之服務。")%>
                        </p>
                    </div>

                    <div class="not007" id="photographyRemark" style="display: none;">
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm054_caption", "攝影需求申請流程說明：")%>
                        </h2>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_11", "1.先預約拍攝時間，不可臨時插隊，若撞期，請自行與其他單位協調拍攝時間。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_21", "2.拍攝日5個工作天前，負責的企劃或PM須主動召開會議，與攝影師、設計、廚師…等人討論呈現方式，並準備相關物品。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_31", "3.拍攝當日相關物品、布置物等須備妥，需自上午即開始拍攝，若因前置作業疏漏導致攝影師須加班，相關單位請支付加班費用，或擇日再拍。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_41", "4.若有老闆交辦或緊急狀況，可例外處理，但需由行銷處主管同意。")%>
                        </p>
               
                    </div>
                   
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false" />
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />
                    </div>
         
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
    </form>
    <script type="text/javascript">
        TOPCO.FnBeforeDraft = function (data) {
            return applyDoTransaction(data);
        }

        TOPCO.FnBeforeSubmit = function (data) {
            return applyDoTransaction(data);
        }

        TOPCO.FnsReady.push(function () {
            //表單載入後事件


            var grid = agent.findGridFromTableName('', 'FRM147_D1');
            var $count = $('#listCount').val();
            var domCount = grid.getBlockCountDom();

            if ($count != domCount) {
                for (var i = 0; i < parseInt($count) - 1; i++) {
                    grid.appendBlock(0);
                }
            }

            var frm147 = agent.FormTablesByName.FRM147.Rows[0];
            //暫存後再開啟會一直帶入會簽人員，這邊進行排除，避免太多會簽人員無法暫存或送件
            if (frm147['DestinationUserB'] == '' || frm147['DestinationUserB'] == undefined) {
                fillCosignUsers();    
            }
            var now = new Date();
            var formatedDate = formatInputDate(now);
            //暫存帶入主表的值及欄位狀態啟用不啟用的顯示設定
            $('#dtpDate input').val(formatedDate);
            $('#hidHireDate input').val(formatedDate);
            if (frm147['HireDate'] != '' && frm147['HireDate'] != undefined) {
                $('#dtpDate input').val(frm147['HireDate']);
                $('#hidHireDate input').val(frm147['HireDate']);
            }
            if (frm147['DeptNo'] == '') {
                $('input[name=chkOtherDept]').attr('checked', true);
                $('#txtDeptName input').attr('disabled', false);
                $('#txtDeptName').css('background-color', '#fff');
                $('#ddlDeptNo select').attr('disabled', true);
                $('#ddlDeptNo').css('background-color', '#e9ecef');
            }
            else {
                $('#txtDeptName input').val('');
            }
            if (frm147['Leader'] == '') {
                $('input[name=chkOtherLeader]').attr('checked', true);
                $('#txtLeaderName input').attr('disabled', false);
                $('#txtLeaderName').css('background-color', '#fff');
                $('#atcLeaderList input').attr('disabled', true);
                $('#atcLeaderList').css('background-color', '#e9ecef');
                $('#atcLeaderList input').val('');
            }
            else {
                $('#txtLeaderName input').val('');
            }
            if (frm147['Assist'] == '') {
                $('input[name=chkOtherAssist]').attr('checked', true);
                $('#txtAssistName input').attr('disabled', false);
                $('#txtAssistName').css('background-color', '#fff');
                $('#atcAssistList input').attr('disabled', true);
                $('#atcAssistList').css('background-color', '#e9ecef');
                $('#atcAssistList input').val('');
            }
            else {
                $('#txtAssistName input').val('');
            }

            //暫存帶入明細Repeater已存入的勾選值
            var d1length = agent.FormTablesByName.FRM147_D1.Rows.length;
            for (var i = 0; i < d1length; i++) {
                var row = agent.FormTablesByName.FRM147_D1.Rows[i];
                $('div[name=jobtype]').eq(i).find('table input[value=' + row['Result']+']').attr("checked", true);

            }
        });

        validateMsg = {
            txtTopicValue: '<%= PageLangs.Get("eform147_validate_txtTopic","請填寫主旨") %>',
            
        };
        
    </script>
</body>
</html>
