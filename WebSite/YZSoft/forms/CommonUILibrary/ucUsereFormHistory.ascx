<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcUsereFormHistory.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_ucUsereFormHistory" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>
<table>
    <tbody>
        <tr>
            <td class="s9lh14ls1" style="vertical-align: top">■ <%=PageLangs.Get("EForm_EFormHistory", "附加表單")%> 
            </td>
            <td style="padding-left: 4px">
                <cc1:AutoComplete ID="atcAttachForm" Width="450px" CssClass="s9lh14ls1" runat="server">
                </cc1:AutoComplete>                
            </td>
        </tr>
    </tbody>
</table>