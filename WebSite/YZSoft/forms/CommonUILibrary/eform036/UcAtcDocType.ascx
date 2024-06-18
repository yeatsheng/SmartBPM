<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcDocType.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform036_UcAtcDocType" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>

<cc1:AutoComplete ID="atcDocType" runat="server" ValueField="doc_type" TextField="doc_type_desc" SearchField="doc_type,doc_type_desc" OnClientSelectedValueChanged="atcDocTypeOnChange">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="doc_type_desc" Title="表單類別" Width="500px" />
    </Columns>
</cc1:AutoComplete>
