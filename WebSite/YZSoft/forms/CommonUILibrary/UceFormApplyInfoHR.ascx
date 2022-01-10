<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormApplyInfoHR.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormApplyInfoHR" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<table width="<%=this.Width ?? "95%"%>" border="0" cellspacing="1" cellpadding="5" bgcolor="#CCCCCC"
    class="s9lh14ls1" style="line-height: 20px">
    <tr bgcolor="#FFFFFF">
        <td align="center" width="16%" bgcolor="#f1f1f1">
            <%=PageLangs.Get("EForm_ApplyInfo_Employee", "申請人員")%>
        </td>
        <td align="center" width="34%">
            <aspxform:XLabel ID="lblApplyEmpName" runat="server"></aspxform:XLabel>
            <asp:Label ID="lblApplyEmpNo_Left" runat="server">(</asp:Label>
            <aspxform:XLabel ID="lblApplyEmpNo" runat="server"></aspxform:XLabel>
            <asp:Label ID="lblApplyEmpNo_Right" runat="server">)</asp:Label>
        </td>
        <td align="center" width="16%" bgcolor="#f1f1f1">
            <%=PageLangs.Get("EForm_ApplyInfo_EFormSN", "申請單號")%>
        </td>
        <td align="center" width="34%">
            <aspxform:XLabel ID="lblFormInstID" runat="server"></aspxform:XLabel>
        </td>
    </tr>
    <tr id="trEmpInfo3" runat="server" bgcolor="#FFFFFF">
        <td align="center" bgcolor="#f1f1f1">
            <%=PageLangs.Get("EForm_ApplyInfo_Dept", "申請部門")%>
        </td>
        <td align="center">
            <aspxform:XLabel ID="lblApplyDeptName" runat="server"></aspxform:XLabel>
            <aspxform:XTextBox ID="hidApplyDeptNO" runat="server" HiddenInput="true"></aspxform:XTextBox>
        </td>
        <td align="center" bgcolor="#f1f1f1">
            <%=PageLangs.Get("EForm_ApplyInfo_ApplyDate", "申請日期")%>
        </td>
        <td align="center">
            <asp:Label ID="lblApplyDate" runat="server"></asp:Label>
            <aspxform:XTextBox ID="hidApplyDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
        </td>
    </tr>
    <tr id="trEmpInfo1" runat="server" bgcolor="#FFFFFF">
        <td align="center" bgcolor="#f1f1f1">
            <%=PageLangs.Get("EForm_ApplyInfo_HireDate", "到職日期")%>
        </td>
        <td align="center">
            <asp:Label ID="lblHireDate" runat="server"></asp:Label>
            <aspxform:XTextBox ID="hidHireDate" runat="server" HiddenInput="true"></aspxform:XTextBox>
        </td>
        <td align="center" bgcolor="#f1f1f1">
            <%=PageLangs.Get("EForm_ApplyInfo_DutyScript", "職稱")%>
        </td>
        <td align="center">
            <aspxform:XLabel ID="lblTitle" runat="server"></aspxform:XLabel></td>
    </tr>
    <tr id="trEmpInfo4" runat="server" bgcolor="#FFFFFF">
        <td align="center" bgcolor="#f1f1f1">
            <asp:Label ID="lblGrpHireDate_Title" runat="server"><%=PageLangs.Get("EForm_ApplyInfo_GrpHireDate", "集團到職日")%></asp:Label>
        </td>
        <td align="center">
            <asp:Label ID="lblGrpHireDate" runat="server"></asp:Label></td>
        <td align="center" bgcolor="#f1f1f1">
            <asp:Label ID="lblGrpWorkYears_Title" runat="server"><%=PageLangs.Get("EForm_ApplyInfo_GrpWorkYears", "工作年資")%></asp:Label>
        </td>
        <td align="center">
            <asp:Label ID="lblGrpWorkYears" runat="server"></asp:Label><asp:Label ID="lblGrpWorkYearsRemark" runat="server" ForeColor="Maroon"><%=PageLangs.Get("EForm_ApplyInfo_GrpWorkYearsRemark", "(不含留職停薪期間)")%></asp:Label>
        </td>
    </tr>
    <tr id="trEmpInfo2" runat="server" bgcolor="#FFFFFF">
        <td align="center" bgcolor="#f1f1f1">
            <%=PageLangs.Get("EForm_ApplyInfo_EStatus", "職務類別")%>
        </td>
        <td align="center">
            <asp:Label ID="lblEStatus" runat="server"></asp:Label></td>
        <td align="center" bgcolor="#f1f1f1">
            <asp:Label ID="lblDclass_Title" runat="server"><%=PageLangs.Get("EForm_ApplyInfo_Dclass", "職等")%></asp:Label>
        </td>
        <td align="center">
            <aspxform:XLabel ID="lblDclass" runat="server"></aspxform:XLabel>
            <aspxform:XTextBox ID="hidDclass" runat="server" HiddenInput="true"></aspxform:XTextBox>
        </td>
        <td align="center" bgcolor="#f1f1f1" visible="false"></td>
        <td align="center" visible="false"></td>
    </tr>
    <tr id="trPriority" runat="server" bgcolor="#FFFFFF">
        <td align="center" colspan="4">
            <div align="left">
                <font color="maroon" id="fontHint">
                    <img src="../images/eform/form_icon_time2.gif" alt='<%=PageLangs.Get("EForm_ApplyInfo_Urgency", "緊急程度")%>' align="absmiddle"
                        height="33" width="35" />
                    <%=PageLangs.Get("EForm_ApplyInfo_Priority", "處理優先等級")%>
                    <aspxform:XDropDownList ID="ddlPriority" runat="server" Width="100px">
                        <asp:ListItem Value="0">一般</asp:ListItem>
                        <asp:ListItem Value="1">緊急</asp:ListItem>
                    </aspxform:XDropDownList>
                </font>
            </div>
        </td>
    </tr>
</table>
<aspxform:XTextBox ID="hidCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
<script>
    FnsReady.push(function () {
        var $divPriority = $('#<%= ddlPriority.ClientID %>');
        var $ddlPriority = $divPriority.find('select');
        if ($ddlPriority.is(':disabled') === true) {
            $divPriority.hide();
            $('#fontHint').append(': ' + $ddlPriority.find("option:selected").text());
        }

        var hidApplyDate = $('#<%= hidApplyDate.ClientID %> input');
        <%--var lblApplyDate = $('#<%= lblApplyDate.ClientID %>');
        lblApplyDate.html(hidApplyDate.val().substring(0, 10).replace(/[-]/gm, '/'));--%>
    });
</script>
