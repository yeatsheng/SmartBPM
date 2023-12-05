<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcAtcAsNo.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform022_UcAtcAsNo" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
 
<cc1:AutoComplete ID="atcAsNo" TextField="ASNO" ValueField="ASNO"
    runat="server" SearchField="ASNO,ASDESC" OnClientSelectedValueChanged="atcAsNoValueChange">
    <Columns>
        <cc1:AutoCompleteColumn BaseFieldName="ASTYPE" HorizontalAlign="Left" Width="100px" Title="資產類別" />
        <cc1:AutoCompleteColumn BaseFieldName="ASNO" HorizontalAlign="Left" Width="150px" Title="資產編號" />
        <cc1:AutoCompleteColumn BaseFieldName="ASDESC" HorizontalAlign="Center" Width="250px" Title="資產名稱" />
    </Columns>
</cc1:AutoComplete>
 