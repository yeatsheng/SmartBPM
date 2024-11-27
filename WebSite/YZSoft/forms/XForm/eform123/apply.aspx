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
        var formData = GetFormData<Form123Data>();
        var masterTable = "FRM123";
        var srv = new FRM123Service(_dbSrv);
        var cocode = LoginUser.CoCode;
        var empno = string.Empty;
        if (formData != null)
        {
            if(formData.APP_EFORM_COMMON.IsBatchHandler == true)
            {
                hidIsBatchHandler.Text = "true";
                uceFormApply.HasSave = true;
                uceFormApply.HasApprove = false;
            }
            cocode = formData.APP_EFORM_COMMON.Cocode;
            empno = formData.FRM123.RecomEmpNo;
            hidNewDept.Value = srv.GetDeptNo(formData.FRM123.NewCoCode, formData.FRM123.NewEmpNo);
            var dt = srv.GetEmp(cocode, empno);
            hidDeptNo.Value = dt.Rows[0]["DEPTNO"].ToString();
            hidDeptAbbv.Value = dt.Rows[0]["DEPTABBV"].ToString();
        }

        uceFormHeader.FormName = PageLangs.Get("EFormName_123", "人才推薦獎金單");
        lblRecomEmpTitle.Text = PageLangs.Get("eform123_RecomEmp", "推薦人員");
        lblNewEmpTitle.Text = PageLangs.Get("eform123_NewEmp", "被推薦人員");
        lblRecomTypeTitle.Text = PageLangs.Get("eform123_RecomType", "推薦類別");
        lblRecomClassTitle.Text = PageLangs.Get("eform123_RecomClass", "核定事由");
        lblRecomAmtTitle.Text = PageLangs.Get("eform123_RecomAmt", "推薦獎金");

        atcRecomEmp.XDataBindText = atcRecomEmp.GetBPMBindingString(tableName: masterTable, colName: "RecomEmp");
        atcRecomEmp.XDataBindValue = atcRecomEmp.GetBPMBindingString(tableName: masterTable, colName: "RecomEmpNo");
        atcNewEmp.XDataBindText = atcNewEmp.GetBPMBindingString(tableName: masterTable, colName: "NewEmp");
        atcNewEmp.XDataBindValue = atcNewEmp.GetBPMBindingString(tableName: masterTable, colName: "NewEmpNo");
        hidRecomEmpName.XDataBind = hidRecomEmpName.GetBPMBindingString(masterTable);
        hidRecomDeptNo.XDataBind = hidRecomDeptNo.GetBPMBindingString(masterTable);
        lblRecomDeptName.XDataBind = lblRecomDeptName.GetBPMBindingString(masterTable);
        hidNewCoCode.XDataBind = hidNewCoCode.GetBPMBindingString(masterTable);
        lblNewCoCodeName.XDataBind = lblNewCoCodeName.GetBPMBindingString(masterTable);
        hidNewEmpName.XDataBind = hidNewEmpName.GetBPMBindingString(masterTable);
        hidNewDeptNo.XDataBind = hidNewDeptNo.GetBPMBindingString(masterTable);
        lblNewDeptName.XDataBind = lblNewDeptName.GetBPMBindingString(masterTable);
        lblNewHireDate.XDataBind = lblNewHireDate.GetBPMBindingString(masterTable);
        lblNewDClass.XDataBind = lblNewDClass.GetBPMBindingString(masterTable);
        lblNewEduName.XDataBind = lblNewEduName.GetBPMBindingString(masterTable);
        lblNewDutyName.XDataBind = lblNewDutyName.GetBPMBindingString(masterTable);
        hidNewLeaderNo.XDataBind = hidNewLeaderNo.GetBPMBindingString(masterTable);
        lblNewLeaderName.XDataBind = lblNewLeaderName.GetBPMBindingString(masterTable);
        ddlRecomType.XDataBind = ddlRecomType.GetBPMBindingString(masterTable);
        hidRecomTypeName.XDataBind = hidRecomTypeName.GetBPMBindingString(masterTable);
        ddlRecomClass.XDataBind = ddlRecomClass.GetBPMBindingString(masterTable);
        hidRecomClassName.XDataBind = hidRecomClassName.GetBPMBindingString(masterTable);
        txtRecomAmt.XDataBind = txtRecomAmt.GetBPMBindingString(masterTable);
        txtRemark.XDataBind = txtRemark.GetBPMBindingString(masterTable);

        hidRecomTypeName.HiddenExpress = string.Format("javascript('RecomTypeValueChange',{0})", ddlRecomType.XDataBind);
        hidRecomClassName.HiddenExpress = string.Format("javascript('RecomClassValueChange',{0})", ddlRecomClass.XDataBind);
        txtRecomAmt.HiddenExpress = string.Format("javascript('showAmt',{0})", ddlRecomClass.XDataBind);

        if (Request["tid"] != null)
        {
            hidBpStation.Value = GetBPstation();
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
            {
                divJXX.Visible = true;
            }
            if (new List<string> { "A01", "J18" }.Any(x => cocode == x))
                divA01.Visible = true;
            if (new List<string> { "H", "H01" }.Any(x => cocode == x))
                divH.Visible = true;
            if (new List<string> { "J23" }.Any(x => cocode == x))
                divJ23.Visible = true;
        }

        atcRecomEmp.DataSource = srv.GetEmp(cocode);
        atcNewEmp.DataSource = srv.GetEmp();

        foreach (AutoCompleteColumn column in atcRecomEmp.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm123_Emp_{0}", column.BaseFieldName), column.Title);
        }
        foreach (AutoCompleteColumn column in atcNewEmp.Columns)
        {
            column.Title = PageLangs.Get(string.Format("EForm123_Emp_{0}", column.BaseFieldName), column.Title);
        }
        foreach (ListItem listItem in ddlRecomClass.Items)
        {
            listItem.Text = PageLangs.Get(string.Format("eform123_RecomClass_{0}", listItem.Value), listItem.Text);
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
                    <uc3:uceFormApplyInfoHR id="uceFormApplyInfoHR" runat="server" DisplayStyle="A"></uc3:uceFormApplyInfoHR>
                     <div class="row TBborder mt-4">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblRecomEmpTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-6 ContentB">
                             <cc1:AutoComplete ID="atcRecomEmp" runat="server" ValueField="empno" TextField="co_empno_namec" SearchField="empno,empnamec,cocode,coabbv,deptabbv" OnClientSelectedValueChanged="atcRecomEmpOnChange">
                                <Columns>
                                    <cc1:AutoCompleteColumn BaseFieldName="coabbv" Title="公司名稱" />
                                    <cc1:AutoCompleteColumn BaseFieldName="deptabbv" Title="部門名稱" />
                                    <cc1:AutoCompleteColumn BaseFieldName="empno" Title="工號" />
                                    <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="姓名" />
                                </Columns>
                            </cc1:AutoComplete>                            
                            <aspxform:XTextBox ID="hidRecomEmpName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidRecomDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidIsBatchHandler" runat="server" HiddenInput="true"></aspxform:XTextBox>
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
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblNewEmpTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-6 ContentB">
                             <cc1:AutoComplete ID="atcNewEmp" runat="server" ValueField="empno" TextField="co_empno_namec" SearchField="empno,empnamec,cocode,coabbv,deptabbv" OnClientSelectedValueChanged="atcNewEmpOnChange">
                                <Columns>
                                    <cc1:AutoCompleteColumn BaseFieldName="coabbv" Title="公司名稱" />
                                    <cc1:AutoCompleteColumn BaseFieldName="deptabbv" Title="部門名稱" />
                                    <cc1:AutoCompleteColumn BaseFieldName="empno" Title="工號" />
                                    <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="姓名" />
                                </Columns>
                            </cc1:AutoComplete>
                            <aspxform:XTextBox ID="hidNewCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidNewEmpName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                            <aspxform:XTextBox ID="hidNewDeptNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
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
                            <aspxform:XTextBox ID="hidNewLeaderNo" runat="server" HiddenInput="true"></aspxform:XTextBox>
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
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblRecomTypeTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-6 ContentB">
                             <aspxform:XDropDownList ID="ddlRecomType" runat="server" CssClass="w-100"></aspxform:XDropDownList>
                            <aspxform:XTextBox ID="hidRecomTypeName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                        <div class="col-2 Title bg-gray">
                           <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblRecomClassTitle" runat="server"></aspxform:XLabel>
                        </div>
                        <div class="col-2 ContentB">
                            <aspxform:XDropDownList ID="ddlRecomClass" runat="server">
                                <asp:ListItem Value="" Text=""></asp:ListItem>
                                <asp:ListItem Value="A" Text="錄用報到"></asp:ListItem>
                                <asp:ListItem Value="B" Text="試用期滿審核通過"></asp:ListItem>
                                <asp:ListItem Value="C" Text="服務滿一年"></asp:ListItem>
                                <asp:ListItem Value="D" Text="計時人員或其他"></asp:ListItem>
                            </aspxform:XDropDownList>            
                            <aspxform:XTextBox ID="hidRecomClassName" runat="server" HiddenInput="true"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                            <span class="font-red">*</span>
                            <aspxform:XLabel ID="lblRecomAmtTitle" runat="server"></aspxform:XLabel>                           
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRecomAmt" runat="server" CssClass="w-15" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="row TBborder">
                        <div class="col-2 Title bg-gray">
                           <%=PageLangs.Get("EForm123_Remark", "說明")%>
                        </div>
                        <div class="col-10 ContentB">
                            <aspxform:XTextBox ID="txtRemark" runat="server" Rows="3" CssClass="w-100" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
                        </div>
                    </div>
                    <div class="mt-4">
                        <uc3:ucSelectCoSign ID="ucSelectCoSign" runat="server"></uc3:ucSelectCoSign>
                        <uc3:uceFormFileUpload ID="uceFormFileUpload" runat="server"></uc3:uceFormFileUpload>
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
                 <input type="hidden" id="hidDeptNo" runat="server" />
                 <input type="hidden" id="hidDeptAbbv" runat="server" />
                 <input type="hidden" id="hidNewDept" runat="server" />
            </div>
        </div>
        <uc3:loading id="ucLoading" runat="server"></uc3:loading>
        <script type="text/javascript">
		TOPCO.FnBeforeDraft = function (data) {
            return applyDoTransaction(data);
		}

		TOPCO.FnBeforeSubmit = function (data) {
            return applyDoTransaction(data);
		}
		
        TOPCO.FnsReady.push(function () {
            if ($('#hidIsBatchHandler input').val() != 'true')
                TOPCO.lockRejectForm();
            else if ($('#hidIsBatchHandler input').val() == 'true') {
                $('#Custom_Approve_XButton').removeClass('d-none');
            }
            if ($('#hidDeptNo').val() !== '')
                $('#hidRecomDeptNo input').val($('#hidDeptNo').val());
            if ($('#hidDeptAbbv').val() !== '')
                $('#lblRecomDeptName span').text($('#hidDeptAbbv').val());
            if ($('#hidNewDept').val() !== '')
                $('#hidNewDeptNo input').val($('#hidNewDept').val());
            atcNewEmpOnChange('', '', '', agent.FormTablesByName.FRM123.Rows[0]['NewCoCode'], agent.FormTablesByName.FRM123.Rows[0]['NewEmpNo']);
            showAmt(agent.FormTablesByName.FRM123.Rows[0]['RecomClass']);
            if (agent.FormTablesByName.FRM123.Rows[0]['RecomAmt'] !== '')
                $('#txtRecomAmt input').val(agent.FormTablesByName.FRM123.Rows[0]['RecomAmt']);
        });
            validateMsg = {
                RecomEmpValue: '<%= PageLangs.Get("eform123_validate_atcRecomEmp","請選擇推薦人員") %>',
                NewEmpValue: '<%= PageLangs.Get("eform123_validate_atcNewEmp","請選擇被推薦人員") %>',
                RecomTypeValue: '<%= PageLangs.Get("eform123_validate_ddlRecomType","請選擇推薦類別") %>',
                RecomClassValue: '<%= PageLangs.Get("eform123_validate_ddlRecomClass","請選擇核定事由") %>',
                RecomAmtIsNaNValue: '<%= PageLangs.Get("eform123_validate_txtRecomAmtIsNaN","推薦獎金需為數字！") %>',
                RecomAmtErrorValue: '<%= PageLangs.Get("eform123_validate_txtRecomAmt","請輸入推薦獎金！") %>',
                RecomType3: '<%=PageLangs.Get("eform123_tableH_td1", "業務、運輸")%>',
                RecomType4: '<%=PageLangs.Get("eform123_tableJ23_td3", "工程師")%>',
                RecomType6: '<%=PageLangs.Get("eform123_tableA_td7", "營運幕僚")%>',
                RecomTypeA3: '<%=PageLangs.Get("eform123_tableA_td5", "業務銷售")%>',
                RecomTypeA4: '<%=PageLangs.Get("eform123_tableA_td8", "環工工程師")%>',
                RecomTypeA5: '<%=PageLangs.Get("eform123_tableA_td9", "設備工程師")%>',
                pJXXExp1: '<%=PageLangs.Get("eform123_pJXXExp1", "[安永推薦獎金固定1000]")%>',
                pJXXExp1D: '<%=PageLangs.Get("eform123_pJXXExp1D", "[計時人員工作時數滿480小時或滿960小時，每次固定1000]")%>',
            };
        </script>
    </form>
</body>
</html>
