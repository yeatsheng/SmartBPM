<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcUsereFormHistory.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_ucUsereFormHistory" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>


<div class="row TBborder" id="divUsereFormHistory">
    <div class="col-2 Title bg-gray">
        <%=PageLangs.Get("EForm_EFormHistory", "附加表單")%>  
    </div>
    <div class="col-10 ContentB BrText">
        <cc1:AutoComplete ID="atcAttachForm" runat="server" ValueField="FormInstID" TextField="Folio" OnClientSelectedValueChanged="UsereFormHistoryOnChange"></cc1:AutoComplete>
        <asp:HyperLink ID="linkAttach" runat="server" Visible="false" Target="_blank"></asp:HyperLink>
    </div>
    <aspxform:XTextBox ID="hidAttachFormUrl" runat="server" HiddenInput="true"></aspxform:XTextBox>
</div>
<script>
    function UsereFormHistoryOnChange(a, b, c) {
        debugger;
    }
</script>