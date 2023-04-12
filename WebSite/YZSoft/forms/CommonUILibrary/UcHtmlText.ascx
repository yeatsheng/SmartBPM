<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcHtmlText.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcHtmlText" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>

<aspxform:XLabel ID="lblData" runat="server" CssClass="w-100 text-start ml-1 mt-1 text-break"></aspxform:XLabel>
<div class="d-none">
    <aspxform:XTextBox ID="hidData" runat="server" TextMode="MultiLine"></aspxform:XTextBox>
</div>
<script type="text/javascript">
    function UcHtmlText(text, e, target) {
        $(target).html(TOPCO.toHtmlText(text));
    }
</script>
