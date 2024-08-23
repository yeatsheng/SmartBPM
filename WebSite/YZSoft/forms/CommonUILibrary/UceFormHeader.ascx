<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormHeader.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormHeader" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<hgroup>
    <h1 class="MainTitle font-light-blue">
        <asp:Label ID="lblFolio" runat="server"></asp:Label></h1>
</hgroup>
<div class="logo-box">
    <img id="imgLogo" src="~/YZSoft/forms/images/eForm/form_logo_a.GIF" runat="server" onerror="logoOnError(this);" />
</div>
<aspxform:XTextBox ID="hidFolio" runat="server" HiddenInput="true"></aspxform:XTextBox>
<aspxform:XTextBox ID="hidCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>