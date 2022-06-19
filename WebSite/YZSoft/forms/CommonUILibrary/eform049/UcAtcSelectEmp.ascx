<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcSelectEmp.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform049_UcAtcSelectEmp" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<cc1:AutoComplete ID="atcSelectEmp" runat="server" ValueField="empno" TextField="empnamec" OnClientSelectedValueChanged="atcSelectEmpOnChange">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="姓名" Width="50px" />
    </Columns>
</cc1:AutoComplete>
<%--<input type="date" />CoCode:<%=CoCode %>--%>
