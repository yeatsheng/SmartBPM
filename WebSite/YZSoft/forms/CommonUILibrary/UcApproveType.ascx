<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcApproveType.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcApproveType" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row gy-2 gx-3 align-items-center" id="divApproveType" runat="server">
    <div class="col-auto">
        <aspxform:XRadioButtonList ID="rblApproveType" runat="server" RepeatDirection="Horizontal">
            <asp:ListItem Value="HR" Text="非專案"></asp:ListItem>
            <asp:ListItem Value="PRJ" Text="專案"></asp:ListItem>
        </aspxform:XRadioButtonList>
    </div>
    <div class="col-auto">
        <aspxform:XDropDownList ID="ddlProjNo" DataValueField="Value" DataTextField="Text" runat="server" CssClass="d-none"></aspxform:XDropDownList>
         <aspxform:XLabel ID="lblProjName" runat="server" CssClass="d-none"></aspxform:XLabel>
    </div>
    <div class="col-12 TableText font-red">
        <aspxform:XLabel ID="lblExp" runat="server" CssClass="d-none"></aspxform:XLabel>
    </div>
</div>
<script>
    function Resetddl() {
        return '';
    }
    function Disableddl(val) {
        if (val != 'PRJ') {
            return true;
        }
    }
</script>
