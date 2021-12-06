<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormFileUpload.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormFileUpload" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<table class="s9lh14ls1" cellspacing="0" cellpadding="5" style="width:100%;">
    <tbody>
        <tr>
            <td class="s9lh14ls1" style="width:80px;vertical-align: top">■ <%= PageLangs.Get("EForm_AttachFile","附加檔案") %>
            </td>
            <td>
                <aspxform:XAttachments ID="attAttachFiles" runat="server" Width="100%" FileTypes="*.doc;*.docx;*.xls;*.xlsx;*.pdf;*.png;*.jpg;*.jpeg;*.gif"></aspxform:XAttachments>
            </td>
        </tr>
    </tbody>
</table>
