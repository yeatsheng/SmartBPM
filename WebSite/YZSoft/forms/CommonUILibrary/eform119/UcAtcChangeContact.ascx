<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcChangeContact.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform119_UcAtcChangeContact" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
 
<cc1:AutoComplete ID="atcChangeContact" TextField="empnamec" ValueField="empno"
    runat="server" SearchField="deptno,deptabbv,empno,empnamec" OnClientSelectedValueChanged="atcChangeContactValueChange">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="deptno" HorizontalAlign="Center" Width="170px" Title="部門編號" />
        <cc1:AutoCompleteColumn BaseFieldName="deptabbv" HorizontalAlign="Center" Width="160px" Title="部門名稱" />
        <cc1:AutoCompleteColumn BaseFieldName="empno" HorizontalAlign="Center" Width="120px" Title="工號" />
        <cc1:AutoCompleteColumn BaseFieldName="empnamec" HorizontalAlign="Center" Width="120px" Title="姓名" />
    </Columns>
</cc1:AutoComplete>
