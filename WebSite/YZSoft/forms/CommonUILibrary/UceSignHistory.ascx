<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceSignHistory.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceSignHistory" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>


<div class="row TBborder" id="divSignHistory">
    <div class="col-2 Title bg-gray">
        <%= PageLangs.Get("EForm_SignHistory","簽核歷程") %>
    </div>
    <div class="col-10 ContentB BrText">
        <aspxform:XSignTrace ID="XSignTrace1" runat="server" BorderColor="#dcdcdc" BorderWidth="1" Width="650px" />
    </div>
</div>
<script>
    TOPCO.FnsReady.push(function () {
        var $tableSign = $('table.SignTraceDefault');
        $tableSign.find('td.NoCell').hide();
        $tableSign.find('td.StepNameCell').hide();
        $tableSign.find('td.NoColumn').hide();
        $tableSign.find('td.StepNameColumn').hide();
        $tableSign.addClass('w-100');

        if ($tableSign.find('.DataRow').length === 0) {
            $('#divSignHistory').hide();
        }
    });
</script>