<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcApproveType.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcApproveType" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row" id="divApproveType" runat="server">
    <div class="col-3">
        <aspxform:XRadioButtonList ID="rblApproveType" runat="server" RepeatDirection="Horizontal" RepeatLayout="Table">
            <asp:ListItem Value="false" Text="非專案"></asp:ListItem>
            <asp:ListItem Value="true" Text="專案"></asp:ListItem>
        </aspxform:XRadioButtonList>
    </div>
    <div class="col-9">
        <aspxform:XDropDownList ID="ddlProjects" DataValueField="Value" DataTextField="Text" runat="server" CssClass="d-none"></aspxform:XDropDownList>
         <aspxform:XLabel ID="lblProjects" runat="server" CssClass="d-none"></aspxform:XLabel>
    </div>
    <div class="col-12 TableText font-red">
        <aspxform:XLabel ID="lblExp" runat="server" CssClass="d-none"></aspxform:XLabel>
    </div>
</div>
<script>
    var $divApproveType = $('#<%= rblApproveType.ClientID %>');
    var $rblApproveType = $divApproveType.find('input:checked');
    var $divProjects = $('#<%= ddlProjects.ClientID %>');
    var $ddlProjects = $divProjects.find('select');
    $divApproveType.on('change', function (e) {
        console.log($rblApproveType);
        $ddlProjects.val(0);
    }); 
</script>
