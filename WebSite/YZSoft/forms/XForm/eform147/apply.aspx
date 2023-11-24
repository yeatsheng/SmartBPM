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
        cocode = LoginUser.CoCode;
        var userInfo = LoginUser;
        lblProofreaderNo.Text = userInfo.UserID;

        DateTime today = DateTime.Today;
        var newDateValue = srv.GetEstimatedDeadline(cocode, today);
        txtEstimatedDeadline.Text = newDateValue.ToString();
        if (Request["tid"] != null) { //退件
            lblApplyEmpNo_Left.Visible = false;
            lblProofreaderNo.Visible = false;
            lblApplyEmpNo_Right.Visible = false;

            ddlCategoryId.Visible = false;
            hidCategory.Visible = true;
            hidCategory.HiddenInput = false;//案件類別
            ddlRequiredTypeId.Visible = false;
            hidRequiredType.Visible = true;
            hidRequiredType.HiddenInput = false;//項目
        }


        rblFormNeedId.XDataBind = rblFormNeedId.GetBPMBindingString(masterTable);//表單需求
        hidFormNeed.XDataBind = hidFormNeed.GetBPMBindingString(masterTable);
        txtEstimatedDeadline.XDataBind = txtEstimatedDeadline.GetBPMBindingString(masterTable);
        txtCaseName.XDataBind = txtCaseName.GetBPMBindingString(masterTable);//案件名稱
        lblProofreader.XDataBind = lblProofreader.GetBPMBindingString(masterTable);//校稿人員
        txtOtherDesc.XDataBind = txtOtherDesc.GetBPMBindingString(masterTable);
        chkProvideMaterialId.XDataBind = chkProvideMaterialId.GetBPMBindingString(masterTable);//已提供素材
        hidProvideMaterial.XDataBind = hidProvideMaterial.GetBPMBindingString(masterTable);//已提供素材


        //hidCategory.HiddenExpress = string.Format("javascript('CategoryValueChange',{0})", ddlCategoryID.XDataBind);//類別
        hidProvideMaterial.HiddenExpress = string.Format("javascript('chkProvideMaterialIdValueChange',{0})", chkProvideMaterialId.XDataBind);



        //已提供素材R2
        System.Data.DataTable dtCom = srv.GetR2ProvideMaterial();
        chkProvideMaterialId.DataSource = dtCom;
        chkProvideMaterialId.DataBind();


        #region BPM綁定明細表資料欄位
        //ddlCategoryId.HiddenExpress = string.Format("javascript('newGetFormNeedValue',{0})", rblFormNeedId.XDataBind);
        tableD1.SetGridAttr(d1Table);
        ddlRequiredTypeId.XDataBind = ddlRequiredTypeId.GetBPMBindingString(d1Table);
        hidRequiredType.XDataBind = hidRequiredType.GetBPMBindingString(d1Table);
        txtPlacement.XDataBind = txtPlacement.GetBPMBindingString(d1Table);//d1擺放位置在選擇申請攝影(VAL=2)的時候隱藏
        txtRequiredQty.XDataBind = txtRequiredQty.GetBPMBindingString(d1Table);//數量
        txtRequiredDescription.XDataBind = txtRequiredDescription.GetBPMBindingString(d1Table);//說明/用途/對象


        ddlCategoryId.XDataBind = ddlCategoryId.GetBPMBindingString(d1Table);//類別
        hidCategory.XDataBind = hidCategory.GetBPMBindingString(d1Table);

        #endregion

        if (Request["did"] != null)//草稿
        {
            lblApplyEmpNo_Left.Visible = false;
            lblProofreaderNo.Visible = false;
            lblApplyEmpNo_Right.Visible = false;
            //在草稿中撈取設計項目，因為在起始畫面的設計項目撈取控制在案件類別的onclick


            //不然d1明細會被清空
            hidFormNeed.HiddenExpress = string.Format("javascript('newGetFormNeedValue',{0})", rblFormNeedId.XDataBind);//需求去抓類別
            hidCategory.HiddenExpress = string.Format("javascript('newGetCategoryValue',{0})", ddlCategoryId.XDataBind);//類別去抓設計項目
            

            //hidRequiredType.HiddenExpress = string.Format("javascript('R3DraftRequiredValue',{0})", ddlRequiredTypeId.XDataBind);
            //hidCategory.HiddenExpress = string.Format("javascript('newGetFormNeedValue',{0})", ddlCategoryId.XDataBind);

            //hidFormNeed.HiddenExpress = string.Format("javascript('FormNeedIdValue',{0})", rblFormNeedId.XDataBind);
            //hidCategory.HiddenExpress = string.Format("javascript('CategoryValue',{0})", ddlCategoryId.XDataBind);//類別
            hidEstimatedDeadline.HiddenExpress = string.Format("javascript('EstimatedDeadlineValue',{0})", txtEstimatedDeadline.XDataBind);

        }
        else if (Request["tid"] != null) { //退件
            //lblApplyEmpNo_Left.Visible = false;
            //lblProofreaderNo.Visible = false;
            //lblApplyEmpNo_Right.Visible = false;
            //ddlCategoryId.Visible = false;
            //hidCategory.Visible = true;
            //hidCategory.HiddenInput = false;//案件類別
            //ddlRequiredTypeId.Visible = false;
            //hidRequiredType.Visible = true;
            //hidRequiredType.HiddenInput = false;//項目

            //hidFormNeed.HiddenExpress = string.Format("javascript('newGetFormNeedValue',{0})", rblFormNeedId.XDataBind);
            //hidEstimatedDeadline.HiddenExpress = string.Format("javascript('EstimatedDeadlineValue',{0})", txtEstimatedDeadline.XDataBind);
            //hidCategory.HiddenExpress = string.Format("javascript('CategoryValueChange',{0})", ddlCategoryId.XDataBind);//類別
        }
        else
        {
            lblApplyEmpNo_Left.Visible = true;
            lblProofreaderNo.Visible = true;
            lblApplyEmpNo_Right.Visible = true;
            hidFormNeed.HiddenExpress = string.Format("javascript('FormNeedIdValueChange',{0})", rblFormNeedId.XDataBind);//加上CategoryValue案件類別
            hidCategory.HiddenExpress = string.Format("javascript('CategoryValueChange',{0})", ddlCategoryId.XDataBind);//類別
            hidRequiredType.HiddenExpress = string.Format("javascript('RequiredValueChange',{0})", ddlRequiredTypeId.XDataBind);
        }

        //打開草稿後新增的ddl沒有存中文
        //hidFormNeed.HiddenExpress = string.Format("javascript('FormNeedIdValueChange',{0})", rblFormNeedId.XDataBind);//加上CategoryValue案件類別
        //hidCategory.HiddenExpress = string.Format("javascript('CategoryValueChange',{0})", ddlCategoryId.XDataBind);//類別
        //hidRequiredType.HiddenExpress = string.Format("javascript('RequiredValueChange',{0})", ddlRequiredTypeId.XDataBind);
        lblMark_Provide.Text = PageLangs.Get("EForm147_MarkProvide", "*圖片/照片：(請提供原始檔格式300dpi以上)");
        lbl_Brief.Text = PageLangs.Get("EForm147_lblBrief", "*請提供需求稿件簡報(文案、尺寸、使用情境)");

        //ddlRequiredType.HiddenExpress = string.Format("javascript('RequiredValueChange',{0})", hidCategory.XDataBind);
        InitializeLang();
        Bind(srv);

    }
    private void Bind(FRM147Service srv)
    {
        ddlRequiredTypeId.Items.Insert(0, new ListItem("", ""));//下拉選單起始空
        ddlCategoryId.Items.Insert(0, new ListItem("", ""));//下拉選單起始空
        var d1Val = "";

        //d1Val = hidCategory.Text;
        //ddlRequiredTypeId.DataSource = srv.GetR3TYPE(d1Val);//明細需求找R3
        //ddlRequiredTypeId.DataBind();

        //ddlCategoryId.Items.Insert(0, new ListItem("", ""));
        //var ddval = "";
        //ddval = hidFormNeed.Text;
        //ddlCategoryId.DataSource = srv.Get147r1(ddval);//類別R1
        //ddlCategoryId.DataBind();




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
    <title></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css?20220713001">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js?20220624001"></script>
    <script src="../../scripts/eForm/eform147.js?20231124002"></script>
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
                            <span><%=PageLangs.Get("eform147_FormNeed", "表單需求")%></span>
                        </div>
                        <div class="col-10 ContentB">
                                <aspxform:XRadioButtonList ID="rblFormNeedId" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="1" id="rblFormNeedId_1" type="radio" name="FormNeedIdOptions" Text="申請設計"></asp:ListItem>
                                    <asp:ListItem Value="2" id="rblFormNeedId_2" type="radio" name="FormNeedIdOptions" Text="申請攝影"></asp:ListItem>
                                </aspxform:XRadioButtonList>
                            <div Style="display: none">
                                   <aspxform:XTextBox ID="hidFormNeed" runat="server" HiddenInput="true" display="none"></aspxform:XTextBox>
            </div>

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
                            <aspxform:XTextBox ID="txtCaseName" runat="server" CssClass="w-100" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <span><%=PageLangs.Get("eform147_Proofreader", "校稿人員")%></span>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XLabel ID="lblProofreader" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblApplyEmpNo_Left" runat="server" Text="("></aspxform:XLabel>
                            <aspxform:XLabel ID="lblProofreaderNo" runat="server"></aspxform:XLabel>
                            <aspxform:XLabel ID="lblApplyEmpNo_Right" runat="server" Text=")"></aspxform:XLabel>
                        </div>
                    </div>

                    <div class="row TBborder" id="div_tableD1"  runat="server">
                        <div class="col-10 ContentB">
                            <div class="col-2 tr-box" id ="divAddedRevisions" >
                                <button class="btn btn-secondary text-start" runat="server" id="btnAdd" disabled  type="button" onclick="addD1Row();"><%= PageLangs.Get("eform147_AddedRevisions","新增設計需求") %></button>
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
                                <th class="tg-0pky table-warning" style="padding: 10px">
                                    <span class="font-red">*</span><%= PageLangs.Get("eform147_DocSeq","序號") %>
                                </th>
                                <th class="tg-0pky table-warning">
                                    <span class="font-red">*</span><%= PageLangs.Get("eform147_CategoryID","案件類別") %>
                                </th>
                                <th class="tg-0pky table-warning">
                                    <span class="font-red">*</span><%= PageLangs.Get("eform147_RequiredV","設計項目") %>
                                </th>
                                <th class="tg-0pky table-warning">
                                    <span class="font-red">*</span><%= PageLangs.Get("eform147_RequiredQty","數量(份)") %>
                                </th>
                                <th class="tg-0pky table-secondary">
                                    <span class="font-red">*</span><%= PageLangs.Get("eform147_Placement","規格/尺寸") %>
                                </th>
                                <th class="tg-0pky table-danger">
                                    <span class="font-red">*</span><%= PageLangs.Get("eform147_RequiredDescriptionD1","說明/用途/對象/擺放位置") %>
                                </th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td >
                                    <aspxform:XGridLineNo ID="xgdDocSeq" runat="server" BorderStyle='None' BorderWidth="1" TextAlign='Center' Width='100%'></aspxform:XGridLineNo></td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                  <aspxform:XDropDownList ID="ddlCategoryId" runat="server" onclick="ddlCategoryIDChange(this)" class="form-select" aria-label="Default select example" DataTextField="Category" DataValueField="CategoryId"></aspxform:XDropDownList>
                                  <aspxform:XTextBox ID="hidCategory" runat="server" HiddenInput="true" ></aspxform:XTextBox>

    <%--<aspxform:XDropDownList ID="ddlCategoryId" runat="server" onclick="ddlCategoryIDChange(this)" class="form-select" aria-label="Default select example" DataTextField="Category" DataValueField="Category"></aspxform:XDropDownList>
    <aspxform:XTextBox ID="hidCategory" runat="server" HiddenInput="true" ></aspxform:XTextBox>--%>


                                </td>
                                <td class="tg-0pky table-light" style="background-color:white">
                                    <aspxform:XDropDownList ID="ddlRequiredTypeId" runat="server" class="form-select" aria-label="Default select example" DataTextField="RequiredName" DataValueField="RequiredTypeId"></aspxform:XDropDownList>                               
                                <aspxform:XTextBox ID="hidRequiredType" runat="server" HiddenInput="true"></aspxform:XTextBox>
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
                            <%=PageLangs.Get("EForm147_ProvideMaterial", "已提供素材")%>
                        </div>
                        <div class="col-10 ContentB BrText AlignL">
                            <div class="col-12 tr-box AlignL">
                                <aspxform:XTextBox ID="hidProvideMaterial" runat="server" HiddenInput="true"></aspxform:XTextBox>
                                <aspxform:XCheckBoxList ID="chkProvideMaterialId" runat="server" RepeatDirection="Horizontal" DataTextField="ProvideMaterial" DataValueField="ProvideMaterialId" >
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
                           <aspxform:XTextBox ID="txtOtherDesc" runat="server" Rows="5" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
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
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="false" />
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="false" />
                        <aspxform:XLabel ID="lbl_Brief" runat="server" Text="*請提供需求稿件簡報(文案、尺寸、使用情境)" style="text-align: left; color: red;"></aspxform:XLabel>

                        <uc3:ucUsereFormHistory ID="ucUsereFormHistory" runat="server" ReadOnly="false" />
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
            </div>
            <div Style="display: none">
                
            </div>
            <div>
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
            $(document).ready(function () {
                TOPCO.FnBeforeDraft = function (data) {
                    //暫存前事件
                    return applyDoTransaction(data);
                }

                TOPCO.FnBeforeSubmit = function (data) {
                    debugger;
                    return applyDoTransaction(data);
                }
            });
		    TOPCO.FnsReady.push(function () {
			    //表單載入後事件
                TOPCO.lockRejectForm(); //退件後會將所有欄位(BPM控件)設定為唯讀
                debugger;
                var rblFormNeedIdval = $('#rblFormNeedId input').val();
                newGetFormNeedValue(); //再呼叫一次
            });
            //必填欄位
            validateMsg = {
                
                txtFormNeedIdValue: '<%= PageLangs.Get("eform147_FormNeedIdValue","表單需求為必填") %>',
                txtCaseNameValue: '<%= PageLangs.Get("eform147_CaseNameValue","案件名稱為必填") %>',            
                ddlCategoryIDValue: '<%= PageLangs.Get("eform147_CategoryIDValue","請選擇案件類別") %>', 
                txtCategoryOtherDescValue: '<%= PageLangs.Get("eform147_CategoryOtherDescValue","其他為必填") %>',
                atcTakerEmpNoValue: '<%= PageLangs.Get("eform147_TakerEmpNoValue","請選擇接單人") %>',
                txtRequiredTypeValue: '<%= PageLangs.Get("eform147_RequiredTypeValue","請選擇設計") %>',
                txtRequiredType2Value: '<%= PageLangs.Get("eform147_RequiredType2Value","請選擇影像") %>',
                txtRequiredQtyValue: '<%= PageLangs.Get("eform147_RequiredQtyValue1","數量(份)必填") %>',
                txtRequiredDescriptionValue: '<%= PageLangs.Get("eform147_DescriptionValue","說明/用途/對象/擺放位置必填") %>',  
                txtPlacementValue: '<%= PageLangs.Get("eform147_PlacementValue1","規格/尺寸必填") %>',
                AttachFilesValue: '<%= PageLangs.Get("eform147_AttachFilesValue","請上傳附件") %>',
            };
        </script>
    </form>
</body>
</html>
