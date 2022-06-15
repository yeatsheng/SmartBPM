<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormFileUpload.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormFileUpload" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row" id="divFormFileUpload">
    <div class="col-2B">
        <%= PageLangs.Get("EForm_AttachFile","附加檔案") %>
    </div>
    <div class="col-10">
        <aspxform:XAttachments ID="attAttachFiles" runat="server" Width="100%"></aspxform:XAttachments>
    </div>
</div>