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
        var formData = GetFormData<Form123Data>();
        var masterTable = "FRM123";
        var srv = new FRM123Service(_dbSrv);
        var cocode = formData.APP_EFORM_COMMON.Cocode;
        var bpStation = GetBPstation();
        uceFormHeader.FormName = PageLangs.Get("EFormName_123", "人才推薦獎金單");
        lblRecomAmtTitle.Text = PageLangs.Get("eform123_RecomAmt", "推薦獎金");

        lblRecomEmp.XDataBind = lblRecomEmp.GetBPMBindingString(masterTable);
        lblRecomDeptName.XDataBind = lblRecomDeptName.GetBPMBindingString(masterTable);
        lblNewEmp.XDataBind = lblNewEmp.GetBPMBindingString(masterTable);
        lblNewCoCodeName.XDataBind = lblNewCoCodeName.GetBPMBindingString(masterTable);
        lblNewDeptName.XDataBind = lblNewDeptName.GetBPMBindingString(masterTable);
        lblNewDutyName.XDataBind = lblNewDutyName.GetBPMBindingString(masterTable);
        lblNewLeaderName.XDataBind = lblNewLeaderName.GetBPMBindingString(masterTable);
        lblNewDClass.XDataBind = lblNewDClass.GetBPMBindingString(masterTable);
        lblNewHireDate.XDataBind = lblNewHireDate.GetBPMBindingString(masterTable);
        lblNewEduName.XDataBind = lblNewEduName.GetBPMBindingString(masterTable);
        lblRecomTypeName.XDataBind = lblRecomTypeName.GetBPMBindingString(masterTable);
        lblRecomClassName.XDataBind = lblRecomClassName.GetBPMBindingString(masterTable);
        uctRemark.XDataBind = uctRemark.GetBPMBindingString(masterTable);
        hidNewCoCode.XDataBind = hidNewCoCode.GetBPMBindingString(masterTable);
        hidNewDeptNo.XDataBind = hidNewDeptNo.GetBPMBindingString(masterTable);
        hidNewLeaderNo.XDataBind = hidNewLeaderNo.GetBPMBindingString(masterTable);
        hidRecomEmpName.XDataBind = hidRecomEmpName.GetBPMBindingString(masterTable);
        hidRecomEmpNo.XDataBind = hidRecomEmpNo.GetBPMBindingString(masterTable);
        hidNewEmpName.XDataBind = hidNewEmpName.GetBPMBindingString(masterTable);
        hidNewEmpNo.XDataBind = hidNewEmpNo.GetBPMBindingString(masterTable);

        if (bpStation.Equals("A") || bpStation.Equals("B"))
        {
            spanRecomAmt.Visible = true;
            txtRecomAmt.Visible = true;
            lblRecomAmt.Visible = false;
            txtRecomAmt.XDataBind = txtRecomAmt.GetBPMBindingString(masterTable);
        }
        else
        {
            spanRecomAmt.Visible = false;
            txtRecomAmt.Visible = false;
            lblRecomAmt.Visible = true;
            hidRecomAmt.XDataBind = hidRecomAmt.GetBPMBindingString(masterTable);
            lblRecomAmt.HiddenExpress = string.Format("javascript('AmtFormat',{0})", hidRecomAmt.XDataBind);
        }

        if (Request["tid"] != null)
        {
            hidBpStation.Value = bpStation;
        }

        if (cocode.Equals("A"))
        {
            divA.Visible = true;
            divJXX.Visible = false;
            divA01.Visible = false;
            divH.Visible = false;
            divJ23.Visible = false;
        }
        else
        {
            divA.Visible = false;
            if (new List<string> { "J07", "J10", "J17" }.Any(x => cocode == x))
                divJXX.Visible = true;
            if (new List<string> { "A01", "J18" }.Any(x => cocode == x))
                divA01.Visible = true;
            if (new List<string> { "H", "H01" }.Any(x => cocode == x))
                divH.Visible = true;
            if (new List<string> { "J23" }.Any(x => cocode == x))
                divJ23.Visible = true;
        }
        //除了收件匣，其他匣開啟表單隱藏意見欄
        if (Request["pid"] == null)
        {
            uceFormComment.Visible = false;
        }
    }

</script>
<!DOCTYPE html>
<html lang="en" xmlns:xform="xmlns:xform">
<head runat="server">
    <title><%=PageLangs.Get("EFormName_123", "人才推薦獎金單")%></title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1, maximum-scale=0.5" />
    <link rel="stylesheet" href="../../style/eForm/style.css">
    <link href="../../style/eForm/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../../style/eForm/all.css">

    <script src="../../scripts/jquery-3.5.1.min.js"></script>
    <script src="../../scripts/eForm/bootstrap.bundle.min.js"></script>
    <script src="../../scripts/eForm/Base.min.js"></script>
    <script src="../../scripts/eForm/eform123.min.js?20241127001"></script>
</head>
<body>
    <form runat="server">
        <div class="bpm-form" runat="server">
            <header class="header">
                <uc3:uceFormHeader id="uceFormHeader" runat="server"></uc3:uceFormHeader>
            </header>
            <section class="main-box">
                <div class="container-fluid">
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" ReadOnly="true" DisplayStyle="A"></uc3:uceFormApplyInfoHR>
                    <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform123_RecomEmp", "推薦人員")%>
                        </div>
                        <div class="col-6 ContentB">
                             <aspxform:XLabel ID="lblRecomEmp" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidRecomEmpName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidRecomEmpNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm123_RecomDept", "推薦人部門")%>
                        </div>
                        <div class="col-2 ContentB">
                            <aspxform:XLabel ID="lblRecomDeptName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform123_NewEmp", "被推薦人員")%>
                        </div>
                        <div class="col-6 ContentB">
                             <aspxform:XLabel ID="lblNewEmp" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidNewEmpName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidNewEmpNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm123_NewCoCode", "被推薦公司")%>
                        </div>
                        <div class="col-2 ContentB">
                            <aspxform:XLabel ID="lblNewCoCodeName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm123_NewDept", "被推薦部門")%>
                        </div>
                        <div class="col-2 ContentB">
                            <aspxform:XLabel ID="lblNewDeptName" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidNewCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidNewDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidNewLeaderNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm123_NewDuty", "被推薦職位")%>
                        </div>
                        <div class="col-2 ContentB">
                            <aspxform:XLabel ID="lblNewDutyName" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm123_NewLeader", "用人單位主管")%>
                        </div>
                        <div class="col-2 ContentB">
                            <aspxform:XLabel ID="lblNewLeaderName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm_ApplyInfo_Dclass", "職等")%>
                        </div>
                        <div class="col-2 ContentB">
                             <aspxform:XLabel ID="lblNewDClass" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm_ApplyInfo_HireDate", "到職日期")%>
                        </div>
                        <div class="col-2 ContentB">
                            <aspxform:XLabel ID="lblNewHireDate" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("EForm123_NewEduName", "最高學歷")%>
                        </div>
                        <div class="col-2 ContentB">
                            <aspxform:XLabel ID="lblNewEduName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform123_RecomType", "推薦類別")%>
                        </div>
                        <div class="col-6 ContentB">
                             <aspxform:XLabel ID="lblRecomTypeName" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 Title bg-gray">
                            <%=PageLangs.Get("eform123_RecomClass", "核定事由")%>
                        </div>
                        <div class="col-2 ContentB">
                            <aspxform:XLabel ID="lblRecomClassName" runat="server"></aspxform:XLabel>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                           <span id="spanRecomAmt" class="font-red" runat="server">*</span>
                            <aspxform:XLabel ID="lblRecomAmtTitle" runat="server"></aspxform:XLabel>       
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRecomAmt" runat="server" CssClass="w-15" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                            <aspxform:XLabel ID="lblRecomAmt" runat="server"></aspxform:XLabel>
                            <aspxform:XTextBox ID="hidRecomAmt" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                           <%=PageLangs.Get("EForm123_Remark", "說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <uc3:ucHtmlText ID="uctRemark" runat="server" />
                        </div>
                    </div>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server" ReadOnly="true"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server" ReadOnly="true"></uc3:uceFormFileUpload>
                        <uc3:uceSignHistory ID="uceSignHistory" runat="server"></uc3:uceSignHistory>
                        <uc3:uceFormComment ID="uceFormComment" runat="server"></uc3:uceFormComment>
                        <div class="col-12">
                            <h2 class="SubTitle"><%=PageLangs.Get("eform123_Desc", "注意事項")%>：
                            </h2>
                            <div id="divJXX" runat="server" visible="false">
                                <p id="pJXXExp1" class="ListText font-red">
                                </p>
                            </div>
                            <div id="divA01" runat="server" visible="false">
                                <p class="ListText font-red">
                                    <%=PageLangs.Get("eform123_A01_Exp1", "1.被推薦人經試用考核通過正式任用，人力資源處申請發予推薦人第一次獎勵金新臺幣壹仟元整。")%>
                                </p>
                                <p class="ListText font-red">
                                    <%=PageLangs.Get("eform123_A01_Exp2", "2.被推薦人經於公司服務滿一年後，人力資源處申請發予推薦人第二次獎勵金新臺幣貳仟元整。")%>
                                </p>
                            </div>
                            <div id="divA" runat="server">
                                <p class="ListText font-red">
                                    <%=PageLangs.Get("eform123_A_Exp1", "1.推薦獎金發放額度與時程：")%>
                                </p>
                                <table class="font-red table-bordered">
                                    <tr>
                                        <td rowspan="4">
                                            <%=PageLangs.Get("EForm_ApplyInfo_Dclass", "職等")%>
                                        </td>
                                        <td rowspan="4">
                                            <%=PageLangs.Get("eform123_tableA_td2", "第一次發放錄用報到")%>
                                        </td>
                                        <td colspan="4"><%=PageLangs.Get("eform123_tableA_td3", "第二次發放(試用考核通過，正式任用)")%></td>
                                    </tr>
                                    <tr>
                                        <td colspan="4"><%=PageLangs.Get("eform123_tableA_td4", "第三次發放(服務滿一年)(同)")%></td>
                                    </tr>
                                    <tr>
                                        <td rowspan="2"><%=PageLangs.Get("eform123_tableA_td5", "業務銷售")%></td>
                                        <td colspan="2"><%=PageLangs.Get("eform123_tableA_td6", "工程技術類")%></td>
                                        <td rowspan="2"><%=PageLangs.Get("eform123_tableA_td7", "營運幕僚")%></td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableA_td8", "環工工程師")%></td>
                                        <td><%=PageLangs.Get("eform123_tableA_td9", "設備工程師")%></td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableA_td10", "三職等以次(及契約人員)")%></td>
                                        <td rowspan="4">1,000</td>
                                        <td>2,000</td>
                                        <td>3,000</td>
                                        <td>2,000</td>
                                        <td>***</td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableA_td11", "四(含) ~ 六職")%></td>
                                        <td>4,000</td>
                                        <td>8,000</td>
                                        <td>4,000</td>
                                        <td>2,000</td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableA_td12", "七(含) ~ 八職")%></td>
                                        <td>8,000</td>
                                        <td>15,000</td>
                                        <td>8,000</td>
                                        <td>6,000</td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableA_td13", "九職等以上")%></td>
                                        <td>10,000</td>
                                        <td>20,000</td>
                                        <td>10,000</td>
                                        <td>10,000</td>
                                    </tr>
                                </table>
                                <p class="ListText font-red">
                                    <%=PageLangs.Get("eform123_A_Exp2", "2.推薦獎金以被推薦人到職時之職類及職等核計。")%>
                                </p>
                            </div>
                            <div id="divJ23" runat="server" visible="false">
                                <p class="ListText font-red">
                                    <%=PageLangs.Get("eform123_J23_Exp1", "職類及發放標準")%>
                                </p>
                                <table class="font-red table-bordered">
                                    <tr>
                                        <td rowspan="2">
                                            <%=PageLangs.Get("EForm_ApplyInfo_Dclass", "職等")%>
                                        </td>
                                        <td rowspan="2">
                                            <%=PageLangs.Get("eform123_tableJ23_td1", "第一次發放(錄用報到)")%>
                                        </td>
                                        <td colspan="2"><%=PageLangs.Get("eform123_tableA_td3", "第二次發放(試用考核通過，正式任用)")%></td>
                                        <td colspan="2"><%=PageLangs.Get("eform123_tableJ23_td2", "第三次發放(服務滿一年)")%></td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableJ23_td3", "工程師")%></td>
                                        <td><%=PageLangs.Get("eform123_tableA_td7", "營運幕僚")%></td>
                                        <td><%=PageLangs.Get("eform123_tableJ23_td3", "工程師")%></td>
                                        <td><%=PageLangs.Get("eform123_tableA_td7", "營運幕僚")%></td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableJ23_td5", "一職等")%></td>
                                        <td rowspan="6">2,000</td>
                                        <td>3,000</td>
                                        <td>2,000</td>
                                        <td>5,000</td>
                                        <td>3,000</td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableJ23_td6", "二職等")%></td>
                                        <td>5,000</td>
                                        <td>2,000</td>
                                        <td>7,000</td>
                                        <td>4,000</td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableJ23_td7", "三職等")%></td>
                                        <td>7,000</td>
                                        <td>3,000</td>
                                        <td>9,000</td>
                                        <td>5,000</td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableJ23_td8", "四職等")%></td>
                                        <td>8,000</td>
                                        <td>4,000</td>
                                        <td>10,000</td>
                                        <td>6,000</td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableJ23_td9", "五職等 ~ 六職等")%></td>
                                        <td>15,000</td>
                                        <td>5,000</td>
                                        <td>15,000</td>
                                        <td>7,000</td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableJ23_td10", "七職等以上")%></td>
                                        <td>20,000</td>
                                        <td>10,000</td>
                                        <td>20,000</td>
                                        <td>10,000</td>
                                    </tr>
                                </table>
                            </div>
                            <div id="divH" runat="server" visible="false">
                                <p class="ListText font-red">
                                    <%=PageLangs.Get("eform123_A_Exp1", "1.推薦獎金發放額度與時程：")%>
                                </p>
                                <table class="font-red table-bordered">
                                    <tr>
                                        <td rowspan="2">
                                            <%=PageLangs.Get("EForm_ApplyInfo_Dclass", "職等")%>
                                        </td>
                                        <td rowspan="2">
                                            <%=PageLangs.Get("eform123_tableJ23_td1", "第一次發放(錄用報到)")%>
                                        </td>
                                        <td colspan="3"><%=PageLangs.Get("eform123_tableA_td3", "第二次發放(試用考核通過，正式任用)")%></td>
                                        <td colspan="3"><%=PageLangs.Get("eform123_tableJ23_td2", "第三次發放(服務滿一年)")%></td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableH_td1", "業務、運輸")%></td>
                                        <td><%=PageLangs.Get("eform123_tableJ23_td3", "工程師")%></td>
                                        <td><%=PageLangs.Get("eform123_tableA_td7", "營運幕僚")%></td>
                                        <td><%=PageLangs.Get("eform123_tableH_td1", "業務、運輸")%></td>
                                        <td><%=PageLangs.Get("eform123_tableJ23_td3", "工程師")%></td>
                                        <td><%=PageLangs.Get("eform123_tableA_td7", "營運幕僚")%></td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableH_td2", "三職等以次(及契約人員)")%></td>
                                        <td rowspan="6">3,000</td>
                                        <td>3,000</td>
                                        <td>5,000</td>
                                        <td>***</td>
                                        <td>3,000</td>
                                        <td>7,000</td>
                                        <td>***</td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableJ23_td8", "四職等")%></td>
                                        <td>4,000</td>
                                        <td>8,000</td>
                                        <td>2,000</td>
                                        <td>4,000</td>
                                        <td>8,000</td>
                                        <td>2,000</td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableH_td3", "五職等")%></td>
                                        <td>4,000</td>
                                        <td>8,000</td>
                                        <td>2,000</td>
                                        <td>5,000</td>
                                        <td>9,000</td>
                                        <td>3,000</td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableH_td4", "六職等")%></td>
                                        <td>4,000</td>
                                        <td>8,000</td>
                                        <td>2,000</td>
                                        <td>6,000</td>
                                        <td>10,000</td>
                                        <td>4,000</td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableH_td5", "七(含) ~ 八職等")%></td>
                                        <td>8,000</td>
                                        <td>15,000</td>
                                        <td>6,000</td>
                                        <td>8,000</td>
                                        <td>15,000</td>
                                        <td>6,000</td>
                                    </tr>
                                    <tr>
                                        <td><%=PageLangs.Get("eform123_tableA_td13", "九職等以上")%></td>
                                        <td>10,000</td>
                                        <td>20,000</td>
                                        <td>10,000</td>
                                        <td>10,000</td>
                                        <td>20,000</td>
                                        <td>10,000</td>
                                    </tr>
                                </table>
                                 <p class="ListText font-red">
                                    <%=PageLangs.Get("eform123_A_Exp2", "2.推薦獎金以被推薦人到職時之職類及職等核計。")%>
                                </p>
                            </div>
                        </div>
                        <uc3:ucFlowMetro ID="ucFlowMetro" runat="server"></uc3:ucFlowMetro>
                        <uc3:uceFormApply ID="uceFormApply" runat="server"></uc3:uceFormApply>
                    </div>
                </div>
            </section>
            <footer>
            </footer>
            <div>
                <input type="hidden" id="hidBpStation" runat="server">
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
            return applyDoTransaction(data);
		};

		TOPCO.FnBeforeSubmit = function (data) {
            return applyDoTransaction(data);
		};
		
		TOPCO.FnsReady.push(function () {
            if (agent.FormTablesByName.FRM123.Rows[0]['RecomClass'] === 'D')
                $('#pJXXExp1').text(validateMsg['pJXXExp1D']);
            else
                $('#pJXXExp1').text(validateMsg['pJXXExp1']);
        });
            TOPCO.FnAfterPost = function (data) {
                //送件提交後事件    
                if (data.success === false) return;
                if (agent.StepName.split('-')[0] === 'FINISH') {
                    var dResult = FinishHandle();
                    return dResult;
                }
            };
            validateMsg = {
                RecomAmtIsNaNValue: '<%= PageLangs.Get("eform123_validate_txtRecomAmtIsNaN","推薦獎金需為數字！") %>',
                RecomAmtErrorValue: '<%= PageLangs.Get("eform123_validate_txtRecomAmt","請輸入推薦獎金！") %>',
                pJXXExp1: '<%=PageLangs.Get("eform123_pJXXExp1", "[安永推薦獎金固定1000]")%>',
                pJXXExp1D: '<%=PageLangs.Get("eform123_pJXXExp1D", "[計時人員工作時數滿480小時或滿960小時，每次固定1000]")%>',
                FinishError1Value: '<%= PageLangs.Get("eform215_validate_FinishError1Value", "寫入HRM失敗！") %>',
            };
        </script>
    </form>
</body>
</html>
