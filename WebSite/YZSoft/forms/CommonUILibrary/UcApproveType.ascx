<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcApproveType.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcApproveType" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>

<div class="row align-items-center" id="divApproveType" runat="server">
    <div class="col-auto">
        <aspxform:XRadioButtonList ID="rblApproveType" runat="server" RepeatDirection="Horizontal">
        </aspxform:XRadioButtonList>
    </div>
    <div class="col-auto">
        <aspxform:XDropDownList ID="ddlProjNo" DataValueField="Value" DataTextField="Text" runat="server" CssClass="d-none"></aspxform:XDropDownList>
         <aspxform:XLabel ID="lblProjName" runat="server" CssClass="d-none"></aspxform:XLabel>
         <aspxform:XTextBox ID="hidProjName" runat="server" HiddenInput="true"></aspxform:XTextBox>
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
    function ProjNoChange(val, e, target) {
        if (val == '')
            $(target).find('input').val('');
        else
            $(target).find('input').val($(target).parent().find('select option:selected').text());
        return true;
    }
</script>
