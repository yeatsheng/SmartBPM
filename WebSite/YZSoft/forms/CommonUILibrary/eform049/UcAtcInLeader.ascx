<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcInLeader.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform049_UcAtcInLeader" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<cc1:AutoComplete ID="atcNewLeaderEmpno" runat="server" ValueField="EMPNO" TextField="EMPNAMEC" SearchField="EMPNO,EMPNAMEC">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="EMPNO" Title="主管工號" Width="80px" />
        <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEC" Title="主管姓名" Width="80px" />
    </Columns>
</cc1:AutoComplete>
