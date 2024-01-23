<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcNewKeepUser.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform022_UcAtcNewKeepUser" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<cc1:AutoComplete ID="atcNewKeepUser" TextField="FORMATTEXT" ValueField="EMPNO"
    runat="server" SearchField="EMPNO,EMPNAMEC" OnClientSelectedValueChanged="atcNewKeepUserValueChange">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="EMPNO" HorizontalAlign="Center" Width="100px" Title="工號" />
        <cc1:AutoCompleteColumn BaseFieldName="EMPNAMEC" HorizontalAlign="Center" Width="150px" Title="姓名" />
    </Columns>
</cc1:AutoComplete>
