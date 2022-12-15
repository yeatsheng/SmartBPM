<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcSelectEmp.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform112_UcAtcSelectEmp" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<cc1:AutoComplete ID="atcChangeEmpno" runat="server" ValueField="EMPNO" TextField="EMPLOYEE" SearchField="deptno,DEPTABBV,empno,empnamec" OnClientSelectedValueChanged="atcSelectEmpOnChange">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="DEPTABBV" Title="部門名稱" Width="40px" />
        <cc1:AutoCompleteColumn BaseFieldName="EMPLOYEE" Title="員工姓名(工號)" Width="75px" />
        <cc1:AutoCompleteColumn BaseFieldName="DEPTABBV" Title="部門名稱" Width="40px" />
        <cc1:AutoCompleteColumn BaseFieldName="EMPLOYEE" Title="員工姓名(工號)" Width="75px" />
    </Columns>
</cc1:AutoComplete>
<%--<input type="date" />CoCode:<%=CoCode %>--%>
