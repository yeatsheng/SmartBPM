<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormFileUpload.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormFileUpload" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row TBborder" id="divFormFileUpload">
    <div class="col-2 Title bg-gray">
        <%= PageLangs.Get("EForm_AttachFile","附加檔案") %>
    </div>
    <div class="col-10 ContentB BrText">
        <aspxform:XAttachments ID="attAttachFiles" runat="server" Width="100%"></aspxform:XAttachments>
    </div>
</div>
<script>
    agent.on({
        ready: function () {
            var $attAttachFiles = $('#<%= attAttachFiles.ClientID  %> input');
            $attAttachFiles.parent().prev().html('<%= PageLangs.Get("EForm_AttachFile_Add","新增附件") %>');
        }
    });
</script>