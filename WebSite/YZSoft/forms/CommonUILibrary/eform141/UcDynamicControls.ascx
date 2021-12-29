<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcDynamicControls.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform141_UcDynamicControls" %>

<asp:Panel ID="Panel1" runat="server" Width="100%" style="border-bottom: dotted 1px silver;padding:3px 0 3px 0;" onmouseover="panel_onmouseover(this)" onmouseout="panel_onmouseout(this)">
    <%= model.ItemName %>
</asp:Panel>