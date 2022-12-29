<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcInDeptno.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform049_UcAtcInDeptno" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<cc1:AutoComplete ID="atcNewDeptno" runat="server" ValueField="DEPTNO" TextField="DEPTABBV" SearchField="DEPTNO,LEADER,DEPTABBV" OnClientSelectedValueChanged="atcInDeptnoOnChange">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="DEPTABBV" Title="部門名稱" Width="150px" />
        <cc1:AutoCompleteColumn BaseFieldName="DEPTNO" Title="部門編號" Width="150px" />
        <cc1:AutoCompleteColumn BaseFieldName="LEADER" Title="部門主管" Width="150px" />
        <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEC" Title="主管姓名" Width="150px" />
    </Columns>
</cc1:AutoComplete>
