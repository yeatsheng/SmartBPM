<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcSelectEmp.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform014_UcAtcSelectEmp" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<%--<cc1:AutoComplete ID="atcChangeEmpno" runat="server" ValueField="EMPNO" TextField="EMPLOYEE" SearchField="EMPLOYEE,DEPTABBV" OnClientSelectedValueChanged="atcSelectEmpOnChange">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="DEPTABBV" Title="部門名稱" Width="80px" />
        <cc1:AutoCompleteColumn BaseFieldName="EMPLOYEE" Title="員工姓名(工號)" Width="150px" />
    </Columns>
</cc1:AutoComplete>--%>
<cc1:AutoComplete ID="atcChangeEmpno" runat="server" ValueField="dutyno" TextField="rank" SearchField="dutyno,rank" OnClientSelectedValueChanged="atcSelectEmpOnChange">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="dutyno" Title="職稱" Width="80px" />
        <cc1:AutoCompleteColumn BaseFieldName="rank" Title="職等" Width="150px" />
    </Columns>
</cc1:AutoComplete>

<%--<input type="date" />CoCode:<%=CoCode %>--%>
