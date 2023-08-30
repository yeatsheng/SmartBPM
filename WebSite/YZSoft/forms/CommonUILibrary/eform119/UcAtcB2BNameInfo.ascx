<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcB2BNameInfo.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform119_UcAtcB2BNameInfo" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
 
<cc1:AutoComplete ID="atcB2BNameInfo" TextField="B2BName" ValueField="B2BName"
    runat="server" SearchField="B2BName,B2BUrl,AccountName,SubAccountName" OnClientSelectedValueChanged="atcB2BNameValueChange">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="B2BName" HorizontalAlign="Center" Width="120px" Title="公司/網域名稱" />
        <cc1:AutoCompleteColumn BaseFieldName="B2BUrl" HorizontalAlign="Center" Width="130px" Title="B2B網址" />
        <cc1:AutoCompleteColumn BaseFieldName="AccountName" HorizontalAlign="Center" Width="100px" Title="帳號總號" />
        <cc1:AutoCompleteColumn BaseFieldName="SubAccountName" HorizontalAlign="Center" Width="100px" Title="個別帳號" />
    </Columns>
</cc1:AutoComplete>
