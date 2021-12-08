<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormComment.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormComment" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<table class="s9lh14ls1" cellspacing="0" cellpadding="5" style="width:100%;">
    <tbody>
        <tr>           
            <td>
                <p>■ <%= PageLangs.Get("EForm_Comment","意見") %></p>
                <aspxform:XTextBox ID="TextBox_Comment" runat="server" Height="104px" Width="91%" TextMode="MultiLine" BorderColor="#DCDCDC" BorderWidth="1"></aspxform:XTextBox>
            </td>
        </tr>
    </tbody>
</table>
<script type="text/javascript">
    $('#<%= TextBox_Comment.ClientID %> textarea').on('change', function (e) {
        var doms = window.parent.document.getElementsByTagName('textarea');
        if (doms.length > 0) {
            doms[doms.length - 1].value = $(this).val();
        }
    });
</script>