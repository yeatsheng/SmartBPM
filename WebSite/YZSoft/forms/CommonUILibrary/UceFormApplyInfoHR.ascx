<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormApplyInfoHR.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormApplyInfoHR" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row">
    <div class="col-2B ">
        <%=PageLangs.Get("EForm_ApplyInfo_Employee", "申請人員")%>
    </div>
    <div class="col-4">
        <aspxform:XLabel ID="lblApplyEmpName" runat="server"></aspxform:XLabel>
        <asp:Label ID="lblApplyEmpNo_Left" runat="server">(</asp:Label>
        <aspxform:XLabel ID="lblApplyEmpNo" runat="server"></aspxform:XLabel>
        <asp:Label ID="lblApplyEmpNo_Right" runat="server">)</asp:Label>
        <aspxform:XTextBox ID="hidApplyEmpNo" runat="server" HiddenInput="true" Visible="false"></aspxform:XTextBox>
    </div>
    <div class="col-2B ">
        <%=PageLangs.Get("EForm_ApplyInfo_EFormSN", "申請單號")%>
    </div>
    <div class="col-4">
        <aspxform:XLabel ID="lblFormInstID" runat="server"></aspxform:XLabel>
    </div>
</div>
<div class="row" id="trEmpInfo3" runat="server">
    <div class="col-2B ">
        <%=PageLangs.Get("EForm_ApplyInfo_Dept", "申請部門")%>
    </div>
    <div class="col-4">
        <aspxform:XLabel ID="lblApplyDeptName" runat="server"></aspxform:XLabel>
        <aspxform:XTextBox ID="hidApplyDeptNO" runat="server" HiddenInput="true"></aspxform:XTextBox>
    </div>
    <div class="col-2B ">
        <%=PageLangs.Get("EForm_ApplyInfo_ApplyDate", "申請日期")%>
    </div>
    <div class="col-4">
        <asp:Label ID="lblApplyDate" runat="server"></asp:Label>
        <aspxform:XTextBox ID="hidApplyDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
    </div>
</div>
<div class="row" id="trEmpInfo1" runat="server">
    <div class="col-2B ">
        <%=PageLangs.Get("EForm_ApplyInfo_HireDate", "到職日期")%>
    </div>
    <div class="col-4">
        <asp:Label ID="lblHireDate" runat="server"></asp:Label>
        <aspxform:XTextBox ID="hidHireDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
    </div>
    <div class="col-2B ">
        <%=PageLangs.Get("EForm_ApplyInfo_DutyScript", "職稱")%>
    </div>
    <div class="col-4">
        <aspxform:XLabel ID="lblTitle" runat="server"></aspxform:XLabel>
    </div>
</div>
<div class="row" id="trEmpInfo4" runat="server">
    <div class="col-2B ">
        <asp:Label ID="lblGrpHireDate_Title" runat="server"><%=PageLangs.Get("EForm_ApplyInfo_GrpHireDate", "集團到職日")%></asp:Label>
    </div>
    <div class="col-4">
        <asp:Label ID="lblGHireDate" runat="server"></asp:Label>
        <aspxform:XTextBox ID="hidGHireDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
    </div>
    <div class="col-2B ">
        <asp:Label ID="lblGrpWorkYears_Title" runat="server"><%=PageLangs.Get("EForm_ApplyInfo_GrpWorkYears", "工作年資")%></asp:Label>
    </div>
    <div class="col-4">
        <aspxform:XLabel ID="lblWorkYears" runat="server"></aspxform:XLabel>
        <asp:Label ID="lblYears" runat="server">
            <%=PageLangs.Get("EForm_ApplyInfo_Year", "年")%>
        </asp:Label>
        <asp:Label ID="lblGrpWorkYearsRemark" runat="server" ForeColor="Maroon">
            <%=PageLangs.Get("EForm_ApplyInfo_GrpWorkYearsRemark", "(不含留職停薪期間)")%>
        </asp:Label>
    </div>
</div>
<div class="row" id="trEmpInfo2" runat="server">
    <div class="col-2B ">
        <%=PageLangs.Get("EForm_ApplyInfo_EStatus", "職務類別")%>
    </div>
    <div class="col-4">
        <aspxform:XLabel ID="lblEStatusName" runat="server" Text="Label"></aspxform:XLabel>
        <aspxform:XTextBox ID="hidEStatus" runat="server" HiddenInput="true"></aspxform:XTextBox>
    </div>
    <div class="col-2B ">
        <asp:Label ID="lblDclass_Title" runat="server"><%=PageLangs.Get("EForm_ApplyInfo_Dclass", "職等")%></asp:Label>
    </div>
    <div class="col-4">
        <asp:Label ID="lblDclass" runat="server"></asp:Label>
        <aspxform:XTextBox ID="hidDclass" runat="server" HiddenInput="true"></aspxform:XTextBox>
    </div>
</div>
<div class="row">
    <div class="col-2B">
        <%=PageLangs.Get("ApplyInfoPriority", "優先等級")%>
    </div>
    <div class="col-10">
        <span id="fontHint"></span>
        <div class="col-3">
            <aspxform:XDropDownList ID="ddlPriority" runat="server" Width="100px">
                <asp:ListItem Value="0">一般</asp:ListItem>
                <asp:ListItem Value="1">緊急</asp:ListItem>
            </aspxform:XDropDownList>
        </div>
    </div>
</div>

<aspxform:XTextBox ID="hidSUser" runat="server" HiddenInput="true"></aspxform:XTextBox>
<aspxform:XTextBox ID="hidSUserName" runat="server" HiddenInput="true"></aspxform:XTextBox>
<aspxform:XTextBox ID="hidXUser" runat="server" HiddenInput="true"></aspxform:XTextBox>
<aspxform:XTextBox ID="hidXUserName" runat="server" HiddenInput="true"></aspxform:XTextBox>

<aspxform:XTextBox ID="hidTaskID" runat="server" HiddenInput="true"></aspxform:XTextBox>
<aspxform:XTextBox ID="hidCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>

<script>
    TOPCO.FnsReady.push(function () {
        var $divPriority = $('#<%= ddlPriority.ClientID %>');
        var $ddlPriority = $divPriority.find('select');
        if ($ddlPriority.is(':disabled') === true) {
            $divPriority.hide();
            $('#fontHint').append($ddlPriority.find("option:selected").text());
        }

        var hidApplyDate = $('#<%= hidApplyDate.ClientID %> input');
    });

    function setHireDate(val) {
        if (val.indexOf('/') < 0) $('#uceFormApplyInfoHR_lblHireDate').html(val.substring(0, 10).replaceAll('-', '/'));
        return true;
    }

    function setApplyDate(val) {
        if (val.indexOf('/') < 0) $('#uceFormApplyInfoHR_lblApplyDate').html(val.substring(0, 10).replaceAll('-', '/'));
        return true;
    }

    function setDclass(val) {
        $('#uceFormApplyInfoHR_lblDclass').html(TOPCO.getDClassNamec(val));
        return true;
    }

    function setGHireDate(val) {
        if (val.indexOf('/') < 0) $('#uceFormApplyInfoHR_lblGHireDate').html(val.substring(0, 10).replaceAll('-', '/'));
        return true;
    }
</script>
