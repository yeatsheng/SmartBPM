<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormApply.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormApply" %>
<table border="0" cellpadding="5" cellspacing="0" class="s9lh14ls1" height="12" width="574">
    <tr>
        <td style="height: 10px; text-align: center;" colspan="3">
            <asp:CheckBox ID="chkReminds" runat="server" AutoPostBack="false" CssClass="s9lh14ls1"
                Visible="false" Text="表單歸檔後，請通知我。" />
        </td>
    </tr>
    <tr>
        <td align="center" height="6" width="191">
            <asp:ImageButton ID="ibtnSend" runat="server" ImageUrl="../images/eform/form_icon_send.gif" OnClientClick="triggerClick(0);return false;"/>
        </td>
        <td align="center" height="6" width="191">
            <asp:ImageButton ID="ibtnSaveAsTemp" runat="server" ImageUrl="../images/eform/form_icon_temp.gif" OnClientClick="triggerClick(2);return false;"/>
        </td>
        <td align="center" height="6" width="192">
            <asp:ImageButton ID="ibtnBack" runat="server" ImageUrl="../images/eform/form_icon_back.gif" OnClientClick="gotoInBox();"/>
        </td>
    </tr>
</table>