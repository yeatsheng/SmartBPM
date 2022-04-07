<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceSignHistory.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceSignHistory" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>


<div class="row">
    <div class="col-2 ">
        <%= PageLangs.Get("EForm_SignHistory","簽核歷程") %>
    </div>
    <div class="col-10">
        <aspxform:XSignTrace ID="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px" />
    </div>
</div>
<script>
    FnsReady.push(function () {
        var $tableSign = $('table.SignTraceDefault');
        $tableSign.find('td.NoCell').remove();
        $tableSign.find('td.StepNameCell').remove();
        $tableSign.find('td.NoColumn').remove();
        $tableSign.find('td.StepNameColumn').remove();
        $tableSign.addClass('w-100');
    });
</script>