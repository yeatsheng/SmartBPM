<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormComment.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormComment" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row TBborder" id="divComment" runat="server">
    <div class="col-2 Title bg-gray">
        <%= PageLangs.Get("EForm_Comment","意見") %>
    </div>
    <div class="col-10 ContentB BrText">
        <textarea id="txtComment" class="w-100 d-block" style="height:80px" runat="server"></textarea>
    </div>
</div>

<script type="text/javascript">
    $('#<%= txtComment.ClientID %>').on('change', function (e) {
        var doms = window.parent.document.getElementsByTagName('textarea');
        if (doms.length > 0) {
            doms[doms.length - 1].value = $(this).val();
        }
    });
    TOPCO.FnsReady.push(function () {        
        if (agent.urlParams.tid === undefined) {
            $('#<%= divComment.ClientID %>').hide();
        }
    });
</script>
