<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcUsereFormHistory028.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_ucUsereFormHistory028" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>



    <div class="col-12 ContentB BrText">
        <cc1:AutoComplete ID="atcAttachForm028" runat="server" ValueField="FormInstID" TextField="Folio" SearchField="FormInstID,Folio" OnClientSelectedValueChanged="UsereFormHistory028OnChange"></cc1:AutoComplete>
        <aspxform:XHyperLink ID="linkAttach" runat="server" Visible="false" Target="_blank"></aspxform:XHyperLink>
    </div>
    <aspxform:XTextBox ID="hidAttachFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>

<script>

    function UsereFormHistory028OnChange(e, row, text) {
        $('#<%= hidAttachFormUrl.ClientID %> input').val(row['ITEMCLIENT']);
        <% if (!string.IsNullOrEmpty(OnClientSelectedValueChanged))
    { %>        
            "<%= OnClientSelectedValueChanged %>(e, row, text)";
        <% } %>


    }

    function setAttachLink(val, constructor, dom) {
        var $a = $(dom).find('a');

        if (val.indexOf('/EFNET/') === 0) val = '<%= EasyFlowURL  %>' + val + '&UserId=<%= LoginUser.UserID %>&Key=<%= EasyFlowId %>';

        var text = agent.FormTablesByName.APP_EFORM_COMMON.Rows[0]['AttachFormName'];
        if (text.indexOf(agent.FormTablesByName.APP_EFORM_COMMON.Rows[0]['AttachForm']) < 0) {
            text += ('(' + agent.FormTablesByName.APP_EFORM_COMMON.Rows[0]['AttachForm'] + ')');
        }

        $a.attr('href', val);
        $a.html(text);
        return false;
    }
</script>
