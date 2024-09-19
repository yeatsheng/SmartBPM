<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcReceriver.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform116_UcAtcReceriver" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<%--<cc1:AutoComplete ID="atcChangeEmpno" runat="server" ValueField="EMPNO" TextField="EMPLOYEE" SearchField="EMPLOYEE,DEPTABBV" OnClientSelectedValueChanged="atcSelectEmpOnChange">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="DEPTABBV" Title="部門名稱" Width="80px" />
        <cc1:AutoCompleteColumn BaseFieldName="EMPLOYEE" Title="員工姓名(工號)" Width="150px" />
    </Columns>
</cc1:AutoComplete>--%>
  <cc1:AutoComplete ID="atcReceriver" runat="server" ValueField="empno" TextField="acText" SearchField="empno,empnamec,empnamee,deptno,acText">
       <Columns>
         <cc1:AutoCompleteColumn BaseFieldName="cocode" Title="公司別" Width="100px" />
         <cc1:AutoCompleteColumn BaseFieldName="empno" Title="員工編號" Width="100px" />
         <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="員工姓名" Width="100px" />
         <cc1:AutoCompleteColumn BaseFieldName="deptabbv" Title="部門名稱" Width="100px" />
       </Columns>
   </cc1:AutoComplete>
