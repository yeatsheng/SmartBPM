<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcUsereFormHistory.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_ucUsereFormHistory" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>


<div class="row TBborder divUsereFormHistory" id="divUsereFormHistory">
    <div class="col-2 Title bg-gray">
        <%=PageLangs.Get("EForm_EFormHistory", "附加表單")%>
    </div>
    <div class="col-10 ContentB BrText">
        <cc1:AutoComplete ID="atcAttachForm" runat="server" ValueField="FormInstID" TextField="Folio" SearchField="FormInstID,Folio" OnClientSelectedValueChanged="UsereFormHistoryOnChange"></cc1:AutoComplete>
        <aspxform:XHyperLink ID="linkAttach" runat="server" Visible="false" Target="_blank"></aspxform:XHyperLink>
    </div>
    <aspxform:XTextBox ID="hidAttachFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>
</div>
<style>
    .divUsereFormHistory table.tbAuto{
        display: block !important;
    }
</style>
<script>
    function UsereFormHistoryOnChange(e, row, text) {
        $('#<%= hidAttachFormUrl.ClientID %> input').val(row['ITEMCLIENT']);
        <% if (!string.IsNullOrEmpty(OnClientSelectedValueChanged))
    { %>        
            "<%= OnClientSelectedValueChanged %>(e, row, text)";
        <% } %>
    }

    function setAttachLink(val, constructor, dom) {
        var $a = $(dom).find('a');
       
        if (val.indexOf('/EFNET/') === 0) val = '<%= EasyFlowURL  %>' + val + '&UserId=<%= LoginUser.UserID %>&Key=<%= EasyFlowId %>';

        if (agent.FormTablesByName.APP_EFORM_COMMON === undefined) return false;

        var text = agent.FormTablesByName.APP_EFORM_COMMON.Rows[0]['AttachFormName'];

        if (text === undefined || text === null) return false;

        if (text.indexOf(agent.FormTablesByName.APP_EFORM_COMMON.Rows[0]['AttachForm']) < 0) {
            text += ('(' + agent.FormTablesByName.APP_EFORM_COMMON.Rows[0]['AttachForm'] + ')');
        }

        $a.attr('href', val);
        $a.html(text);
        return false;
    }
</script>
