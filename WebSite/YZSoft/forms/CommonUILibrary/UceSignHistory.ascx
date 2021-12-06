<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceSignHistory.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceSignHistory" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<table class="s9lh14ls1" cellspacing="0" cellpadding="5">
    <tbody>
        <tr>           
            <td>
                <p>■ <%= PageLangs.Get("EForm_SignHistory","簽核歷程") %></p>
                <aspxform:XSignTrace ID="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px" />
            </td>
        </tr>
    </tbody>
</table>