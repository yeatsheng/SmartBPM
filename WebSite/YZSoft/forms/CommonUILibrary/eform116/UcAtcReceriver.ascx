<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcReceriver.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform116_UcAtcReceriver" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

  <cc1:AutoComplete ID="atcReceriverUser" runat="server" ValueField="empno" TextField="acText" SearchField="empno,empnamec,empnamee,deptno,acText" OnClientSelectedValueChanged="atcReceriverValueChange">
       <Columns>
         <cc1:AutoCompleteColumn BaseFieldName="cocode" Title="公司別" Width="100px" /> 
         <cc1:AutoCompleteColumn BaseFieldName="empno" Title="員工編號" Width="100px" />
         <cc1:AutoCompleteColumn BaseFieldName="empnamec" Title="員工姓名" Width="100px" />
         <cc1:AutoCompleteColumn BaseFieldName="deptabbv" Title="部門名稱" Width="100px" />
       </Columns>
   </cc1:AutoComplete>
