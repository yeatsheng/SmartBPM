<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcUsereFormHistory.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_ucUsereFormHistory" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Assembly="Topco.WebUserControls" Namespace="Topco.WebUserControls.AutoComplete" TagPrefix="cc1" %>


<div class="row" id="divUsereFormHistory">
    <div class="col-2B">
        <%=PageLangs.Get("EForm_EFormHistory", "附加表單")%>  
    </div>
    <div class="col-10">
        <cc1:AutoComplete ID="atcAttachForm" runat="server" ValueField="FormInstID" TextField="Folio"></cc1:AutoComplete>
        <asp:HyperLink ID="linkAttach" runat="server" Visible="false" Target="_blank"></asp:HyperLink>
    </div>
</div>
