<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormComment.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormComment" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<table class="s9lh14ls1" cellspacing="0" cellpadding="5" style="width:100%;">
    <tbody>
        <tr>           
            <td>
                <p>■ <%= PageLangs.Get("EForm_Comment","意見") %></p>
                <asp:TextBox ID="TextBox_Comment" runat="server" Height="104px" TextMode="MultiLine" Width="91%" meta:resourcekey="TextBox_CommentResource2"></asp:TextBox>
            </td>
        </tr>
    </tbody>
</table>
<script type="text/javascript">
    $('#<%= TextBox_Comment.ClientID %>').on('change', function (e) {
        var doms = window.parent.document.getElementsByTagName('textarea');
        if (doms.length > 0) {
            doms[doms.length - 1].value = $(this).val();
        }
    });
</script>