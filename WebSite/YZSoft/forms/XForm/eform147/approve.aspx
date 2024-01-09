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
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceSignHistory.ascx" TagName="uceSignHistory" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UceFormComment.ascx" TagName="uceFormComment" TagPrefix="uc3" %>
<%@ Register Src="~/YZSoft/forms/CommonUILibrary/UcHtmlText.ascx" TagName="ucHtmlText" TagPrefix="uc3" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>


<script runat="server">
    private string cocode;
    protected void Page_Load(object sender, EventArgs e)
    {
        var masterTable = "FRM147";
        var d1Table = "FRM147_D1";
        var srv = new FRM147Service(_dbSrv);
        var _procSrv = new ProcessService();

        uceFormHeader.FormName = PageLangs.Get("eform147_FormName", "行銷設計攝影需求申請單");
        var bpStation = GetBPstation();
        hidBpStation.Value = bpStation;
        cocode = LoginUser.CoCode;

        if (bpStation == "B")
        {
            atcTakerEmpNo.Enabled = true;
            atcTakerEmpNo.Visible = true;
            lblTakerEmpName.Enabled = false;
            lblTakerEmpName.Visible = false;
            divtakerEmpno.Visible = true;
            lblTakerEmp.Visible = false;//避免退件重送時候顯示lbl
        }
        else {
            atcTakerEmpNo.Enabled = false;
            atcTakerEmpNo.Visible = false;
            divtakerEmpno.Visible = false;
        }

        if (bpStation.Equals("D"))
        {
            this.uceFormFileUpload.ReadOnly = false;

        }


        rblFormNeedId.XDataBind = rblFormNeedId.GetBPMBindingString(masterTable);//表單需求
        hidFormNeed.XDataBind = hidFormNeed.GetBPMBindingString(masterTable);
        txtEstimatedDeadline.XDataBind = txtEstimatedDeadline.GetBPMBindingString(masterTable);
        lblCaseName.XDataBind = lblCaseName.GetBPMBindingString(masterTable);//案件名稱

        
        lblProofreader.XDataBind = lblProofreader.GetBPMBindingString(masterTable);//校稿人員
        uctOtherDesc.XDataBind = uctOtherDesc.GetBPMBindingString(masterTable);
        chkProvideMaterialId.XDataBind = chkProvideMaterialId.GetBPMBindingString(masterTable);//已提供素材
        hidProvideMaterial.XDataBind = hidProvideMaterial.GetBPMBindingString(masterTable);//已提供素材

        atcTakerEmpNo.XDataBindText = atcTakerEmpNo.GetBPMBindingString(tableName: masterTable, colName: "TakerEmpName");
        atcTakerEmpNo.XDataBindValue = atcTakerEmpNo.GetBPMBindingString(tableName: masterTable, colName: "TakerEmpNo");
        atcTakerEmpNo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empno", Title = PageLangs.Get("eform112_empno", "工號")});
        atcTakerEmpNo.Columns.Add(new AutoCompleteColumn { BaseFieldName = "empnamec", Title = PageLangs.Get("eform112_empnamec", "中文姓名") });

        //lblTakerEmpName.XDataBind = lblTakerEmpName.GetBPMBindingString(masterTable);

        hidEstimatedDeadline.HiddenExpress = string.Format("javascript('EstimatedDeadlineValue',{0})", txtEstimatedDeadline.XDataBind);

        hidFormNeed.HiddenExpress = string.Format("javascript('FormNeedIdValueApprove',{0})", rblFormNeedId.XDataBind);
        hidProvideMaterial.HiddenExpress = string.Format("javascript('chkProvideMaterialIdValueChange',{0})", chkProvideMaterialId.XDataBind);
        System.Data.DataTable dtCom = srv.GetR2ProvideMaterial();
        chkProvideMaterialId.DataSource = dtCom;
        chkProvideMaterialId.DataBind();
        atcTakerEmpNo.DataSource = srv.GetTakerEmpno();
        atcTakerEmpNo.DataBind();

        #region BPM綁定明細表資料欄位
        tableD1.SetGridAttr(d1Table);
        lblCategory.XDataBind = lblCategory.GetBPMBindingString(d1Table);
        lblRequiredType.XDataBind = lblRequiredType.GetBPMBindingString(d1Table);
        lblRequiredType.XDataBind = lblRequiredType.GetBPMBindingString(d1Table);
        lblRequiredQty.XDataBind = lblRequiredQty.GetBPMBindingString(d1Table);//d1擺放位置在選擇申請攝影(VAL=2)的時候隱藏
        lblPlacement.XDataBind = lblPlacement.GetBPMBindingString(d1Table);//數量
        lblRequiredDescription.XDataBind = lblRequiredDescription.GetBPMBindingString(d1Table);//說明/用途/對象
        #endregion

        var formData = GetFormData<Form147Data>();
        var groupChairman=_procSrv.GetBPRoleUser(formData.FRM147.CoCode, "GroupChairman"); //集董

        //目前簽核者為集團董事長(簽核角色：GroupChairman)，簽核按鈕顯示同意、瞭解和退件
        //if (GetBPstation() == "G" && LoginUser.UserID.Equals(groupChairman))
        //{
        //    uceFormApply.HasUnderstand = true;
        //}
        hidGroupChairman.Value = groupChairman;
        //在集團董事長的前一個簽核者關卡顯示上呈按鈕
        if (GetBPstation().Equals("A") && LoginUser.UserID.Equals(srv.ReportToPreSigner(formData)))
        {
            uceFormApply.HasReportTo = true;
            hidIsReportToChairman.Value = "NO"; //送件的狀態判斷，送件略過集董
        }

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
            hidDestinationUserA.Value = formData.FRM147.DestinationUserA;
        }

        if (!string.IsNullOrEmpty(formData.FRM147.TakerEmpName) && bpStation != "B")
        {
            lblTakerEmpName.Enabled = true;
            lblTakerEmpName.Visible = true;
            divtakerEmpno.Visible = true;
            var TakerEmpNameVal = formData.FRM147.TakerEmpName;
            var TakerEmpNoVal = formData.FRM147.TakerEmpNo;
            //txtTakerEmp.Text = TakerEmpNameVal + "(" + TakerEmpNoVal + ")";
            lblTakerEmp.Text = TakerEmpNameVal + "(" + TakerEmpNoVal + ")";
        }



        lblMark_Provide.Text = PageLangs.Get("EForm147_MarkProvide", "*圖片/照片：(請提供原始檔格式300dpi以上)");
        InitializeLang();
    }
    /// <summary>
    /// 初始化多語系
    /// </summary>
    private void InitializeLang()
    {
        foreach (ListItem listItem in rblFormNeedId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm147_FormNeedId_{0}", listItem.Value), listItem.Text);
        }
        foreach (ListItem listItem in chkProvideMaterialId.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("EForm147_ProvideMaterialId_{0}", listItem.Value), listItem.Text);
        }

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
    <title><%=PageLangs.Get("eform147_FormName", "行銷設計攝影需求申請單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">
    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform147.js?20230914002"></script>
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
        .underline {
  text-decoration: underline;
}
    </style>
</head>
<body>
    <form runat="server">
        <div class="bpm-form">
            <header class="header">
                <uc3:uceFormHeader ID="uceFormHeader" runat="server" ReadOnly="true"></uc3:uceFormHeader>
            </header>
            <setion class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR ID="uceFormApplyInfoHR" runat="server" DisplayStyle="D" ReadOnly="true"></uc3:uceFormApplyInfoHR>
                    <br />
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform147_FormNeed", "表單需求")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="hidFormNeed" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XRadioButtonList ID="rblFormNeedId" runat="server" RepeatDirection="Horizontal" Enabled="false">
                                    <asp:ListItem Value="1" id="rblFormNeedId_1" type="radio" name="FormNeedIdOptions" Text="申請設計" selected="true"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblFormNeedId_2" type="radio" name="FormNeedIdOptions" Text="申請攝影"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span><%=PageLangs.Get("eform147_EstimatedDeadline", "預估交稿日期")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtEstimatedDeadline" runat=server ReadOnly="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidEstimatedDeadline" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform147_CaseName", "案件名稱")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblCaseName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <%--<div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform147_CategoryID", "案件類別")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblCategory" runat="server" Text=""></aspxform:XLabel>
                            <aspxform:XLabel ID="lblCategoryOtherDesc" runat="server" Text=""></aspxform:XLabel>
                            
                        </div>
                    </div>--%>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform147_Proofreader", "校稿人員")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblProofreader" runat="server"></aspxform:XLabel>
                        </div>
                    </div>

             <div class="row TBborder" runat="server" id="divtakerEmpno" >
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <%=PageLangs.Get("EForm147_TakerEmpNo", "接單人")%>
                        </div>
                        <div class="col-4 ContentA AlignL">
                            <cc1:AutoComplete ID="atcTakerEmpNo" TextField="empnamec" ValueField="empno" runat="server" SearchField="empno,empnamec" OnClientSelectedValueChanged="atcTakerEmpNoOnChange">
                            </cc1:AutoComplete>
                            <aspxform:XLabel ID="lblTakerEmp" runat=server text="Label"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblTakerEmpName" runat="server" style="display: none;"></aspxform:XLabel>
                        </div>
                                    
                    </div>

                    <div class="row TBborder" id="div_tableD1"  runat="server">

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
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform147_CategoryID","案件類別") %></th>
                                <th class="tg-0pky table-warning"><span class="font-red">*</span><%= PageLangs.Get("eform147_RequiredV","設計項目") %></th>
                                <th class="tg-0pky table-warning" ><span class="font-red">*</span><%= PageLangs.Get("eform147_RequiredQty","數量(份))") %></th>
                                <th class="tg-0pky table-secondary"><span class="font-red">*</span><%= PageLangs.Get("eform147_Placement","規格/尺寸") %></th>
                                <th class="tg-0pky table-danger"><span class="font-red">*</span><%= PageLangs.Get("eform147_RequiredDescriptionD1","說明/用途/對象/擺放位置") %></th>
                                
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="xgdDocSeq" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XLabel ID="lblCategory" runat=server text="Label"></aspxform:XLabel>
                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XLabel ID="lblRequiredType" runat=server text="Label"></aspxform:XLabel>
                                </td>
                                
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XLabel ID="lblRequiredQty" runat=server text="Label"></aspxform:XLabel>
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                     <uc3:ucHtmlText ID="lblPlacement" runat="server" />
                                </td>
                                 <td class="tg-0pky table-light" style="background-color:white">
                                     <uc3:ucHtmlText ID="lblRequiredDescription" runat="server" />
                                </td>
                            </tr>
                        </tbody>
                    </table>


                    <br />
                 <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm147_ProvideMaterial", "已提供素材")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XTextBox ID="hidProvideMaterial" runat="server" HiddenInput="true" Enabled="false"></aspxform:XTextBox>
                                <aspxform:XCheckBoxList ID="chkProvideMaterialId" runat="server" RepeatDirection="Horizontal" DataTextField="ProvideMaterial" DataValueField="ProvideMaterialId" Enabled="false">
                                </aspxform:XCheckBoxList>
                            </div>
                            <div>
                                <aspxform:XLabel ID="lblMark_Provide" runat="server" Text="*圖片/照片：(請提供原始檔格式300dpi以上)" Style="color: red;"></aspxform:XLabel>
                            </div>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">                          
                            <%=PageLangs.Get("EForm147_OtherDesc", "其他說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctOtherDesc" runat="server" />
                        </div>
                    </div>

                    <br />

                    <div class="not007" id="DesignRemark" style="display: none;">
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm147_caption", "一、設計需求申請流程說明：")%>
                        </h2>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_1", "1.請申請單位務必提供設計需求簡報(文案、尺寸、使用情境)作為附件，並主動與設計同仁溝通需求，以利進行設計編排。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_2", "2.表格內容請填寫詳細，如未提供需求簡報、內容素材資訊不完整、不確定執行的案件需求，恕不受理。(請提早規劃、先上簽呈)")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_3", "3.設計確認後如需送印，申請單位需自行進行請採流程。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_4", "4.申請單位提出需求(須經部主管同意)→行銷部確認內容接單委派→設計交稿/校稿→稿件修改(如有需要，最多三校) →定稿完稿→檔案提供申請單位自行送印發包。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_5", "5.每次完稿後，將提供完稿檔與申請單位歸檔留存，以利往後申請單位業務推展使用。行銷部將定期清理設計素材，不提供保管責任與協尋過往稿件與素材之服務。")%>
                        </p>
                    </div>

                    <div class="not007" id="photographyRemark" style="display: none;">
                        <h2 class="SubTitle" style="color:#831E16"><%=PageLangs.Get("EForm147_caption2", "一、攝影需求申請流程說明：")%>
                        </h2>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_11", "1.先預約拍攝時間，不可臨時插隊，若撞期，請自行與其他單位協調拍攝時間。")%>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_21", "2.拍攝日5個工作天前，負責的企劃或PM須主動召開會議，與攝影師、設計、廚師…等人討論呈現方式，並準備相關物品。")%>
                        </p>
                        <p class="ListText font-red " style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_31", "3.拍攝當日相關物品、布置物等須備妥，")%>
                        <span class='underline'><%=PageLangs.Get("EForm147_caption_312", "需自上午即開始拍攝，若因前置作業疏漏導致攝影師須加班，相關單位請支付加班費用，或擇日再拍。")%></span>
                        </p>
                        <p class="ListText font-red" style="color:#831E16">
                            <%=PageLangs.Get("EForm147_caption_41", "4.若有老闆交辦或緊急狀況，可例外處理，")%>
                         <span class='underline'><%=PageLangs.Get("EForm147_caption_412", "但需由行銷處主管同意。")%></span>

                        </p>
                    </div>
                   
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true" />
                        <uc3:ucUsereFormHistory id="ucUsereFormHistory" runat="server" ReadOnly="true"></uc3:ucUsereFormHistory>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server" />
                        <uc3:uceFormComment ID="uceFormComment" runat="server" />
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server" />
                        <uc3:uceFormApply ID="uceFormApply" runat="server" />                     
                    </div>
         
                </div>
            </setion>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
                <input type="hidden" id="hidApproveType" runat="server">
                <input type="hidden" id="hidDestinationUserA" runat="server">
                <input type="hidden" id="hidIsReportToChairman" runat="server">
                <input type="hidden" id="hidGroupChairman" runat="server">
            </div>
        </div>
        <uc3:loading ID="ucLoading" runat="server" />
        <script type="text/javascript">
            $(document).ready(function () {
                debugger;
                TOPCO.FnBeforeDraft = function (data) {
                    //暫存前事件
                    return approveDoTransaction(data);
                }

                TOPCO.FnBeforeSubmit = function (data, action) {
                    //送件前事件
                    return approveDoTransaction(data, action);
                }

                

            });
            //必填欄位
            validateMsg = {
                AttachFilesValue: '<%= PageLangs.Get("eform147_AttachFilesValue","請上傳附件") %>',
                atcTakerEmpNoValue: '<%= PageLangs.Get("eform147_TakerEmpNoValue","請選擇接單人") %>',
                
            };
        </script>
    </form>
</body>
</html>

