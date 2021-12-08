<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormHeader.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormHeader" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<table border="0" cellpadding="0" cellspacing="0" style="width: 100%">
    <tr>
        <td width="80%" background="../images/eform/eFormTop_bg2.gif" style="padding: 0px;">
            <table width="100%">
                <tr>
                    <td class="eformheadername" style="padding: 0px; width: 99%;" align="center">
                        <asp:Label ID="lblFolio" runat="server"></asp:Label>
                        <aspxform:XTextBox ID="hidFolio" runat="server" HiddenInput="true"></aspxform:XTextBox>
                    </td>
                </tr>
            </table>
        </td>
        <td style="width: 117px; background-image: url(../images/eform/eFormTop_bg1.gif); padding: 0px; text-align: left">
            <img src="../images/eform/eFormTop_bg3.gif" width="63" height="74"></td>
        <td style="width: 90px; background-image: url(../images/eform/eFormTop_bg1.gif); padding: 0px;"></td>
        <td align="right" style="width: 90px; background-image: url(../images/eform/eFormTop_bg1.gif); border-top-style: none; border-right-style: none; border-left-style: none; border-bottom-style: none; padding: 0px;">
            <img id="imgLogo" src="../images/eform/form_logo_a.gif" style="height: 74px; width: 275px; border-width: 0px;" runat="server" />
        </td>
    </tr>
</table>
<aspxform:XTextBox ID="hidCoCode" runat="server" HiddenInput="true"></aspxform:XTextBox>
<script>
    agent.on({
        ready: function () {
            var cocode = $('#<%= hidCoCode.ClientID %> input').val();
            if (cocode !== '') {
                var $imgLogo = $('#<%= imgLogo.ClientID %>');
                $imgLogo.attr('src', '../images/eform/form_logo_' + cocode + '.gif')
            }
        }
    })
</script>
