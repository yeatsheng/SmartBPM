<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceSignHistory.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceSignHistory" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>


<div class="row TBborder" id="divSignHistory">
    <div class="col-2 Title bg-gray">
        <%= PageLangs.Get("EForm_SignHistory","簽核歷程") %>
    </div>
    <div class="col-10 ContentB BrText TBContent">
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

        if ($tableSign.find('.DataRow').length === 0) {
            $('#divSignHistory').hide();
            return;
        }

        var $trHistory = $('table.SignTraceDefault tr.DataRow');

        $trHistory.remove();
        debugger;
        matchHumanAction = ['送件', '瞭解', '上呈', '退回', 'Return', '撤回', 'AGREE', 'Send Back','Direct Send','直送'];
        $trHistory.sort(function (a, b) {

            var x = $(a).find('td.DateCell').html();
            var y = $(b).find('td.DateCell').html();

            if ($(a).find('td.DateCell').html() == '&nbsp;') return 1;

            if ($(b).find('td.DateCell').html() == '&nbsp;') return -1;

            if ($(a).find('td.DateCell').html() == $(b).find('td.DateCell').html()) return 0;

            return $(a).find('td.DateCell').html() > $(b).find('td.DateCell').html() ? 1 : -1;
        }).each(function (index, dom) {
            $('table.SignTraceDefault tbody').append(dom);

            var $dom = $(dom)
            if ($dom.hasClass('Running') === true) {
                $dom.addClass('table-warning');
                return;
            }
          
            if (matchHumanAction.filter(function (m) { return $dom.find('td.ActionCell').html().indexOf(m) >= 0 }).length == 0) {
                $dom.hide()
            }
        })
    });
</script>
