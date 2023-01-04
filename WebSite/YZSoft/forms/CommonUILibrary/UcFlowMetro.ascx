<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcFlowMetro.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcFlowMetro" %>

<div class="dottedline"></div>
<%--<div class="dottedline">
    <span>……………………………………………………………………………………………</span>
</div>
<h2 id="h2Status" class="CenterTitle " runat="server">
    <asp:Label runat="server" ID="lblStats"><%=PageLangs.Get("EForm_FlowMetro_CurrentStatus", "目前狀態")%></asp:Label>
</h2>

<div class="custom-container">
    <ul class="steps-bar" id="ulFlow" runat="server">
    </ul>
</div>--%>

<script>
    function handleBatchHistory() {
        var $firstRow = $('table.SignTraceDefault tr.DataRow').first();
        if ($firstRow.length > 0 && $firstRow.find('td.SignCell').html().indexOf('電子秘書') == 0) {
            //批次發單歷程顯示調整
            var sign1st = $firstRow.find('span.Owner').html();
            var sign2nd = $firstRow.next().find('td.SignCell').html();
            sign1st = sign1st.substring(sign1st.indexOf(':') + 1).replace(')', '');

            if (sign1st != sign2nd) {
                $firstRow.find('td.SignCell').html(sign1st);
                return;
            }

            $firstRow.remove();

            if ($('table.SignTraceDefault tr.DataRow').length <= 1) {
                $('#divSignHistory').remove();
               <%-- $('#<%= h2Status.ClientID %>').remove();
                $('#<%= ulFlow.ClientID %>').remove();--%>
                return;
            }
        }
    }
    TOPCO.FnsReady.push(function () {

        handleBatchHistory();

        var $trHistory = $('table.SignTraceDefault tr.DataRow');

        if ($trHistory.length <= 0) return;

        var coSignName = '<%=PageLangs.Get("countersigned", "會簽中")%>';
        var instSignName = '<%=PageLangs.Get("instSignName", "加簽中")%>';
        var hisInfo = [];

        for (var i = 0; i < $trHistory.length; i++) {
            var $signCell = $($trHistory[i]).find('td.SignCell');
            var $actionCell = $($trHistory[i]).find('td.ActionCell');
            var user = $signCell.html();

            hisInfo.push({
                index:i,
                sign: $signCell.html(),
                action: $actionCell.html(),
                stepName: $($trHistory[i]).find('td.StepNameCell').html(),
                signDate: $($trHistory[i]).find('td.DateCell').html()
            });            

            if ($actionCell.html() === '送件(自動)' || $actionCell.html() === '送件(Auto)') $actionCell.html('<%=PageLangs.Get("EForm_Action_BYPASS", "跳關")%>');
            if ($actionCell.html() === '瞭解') $actionCell.html('<%=PageLangs.Get("UcFlowMetro_Understand", "瞭解")%>');
            if ($actionCell.html() === '上呈') $actionCell.html('<%=PageLangs.Get("UcFlowMetro_ReportTo", "上呈")%>');
            if ($actionCell.html().indexOf('退回') >= 0 || $actionCell.html().indexOf('Return') >= 0 || $actionCell.html().indexOf('撤回') >= 0) {
                $actionCell.html('<%=PageLangs.Get("EForm_Action_REJECT", "退件")%>');
                $actionCell.addClass('reject');
            }

            if ($actionCell.html() === '送件') {
                $actionCell.html('<%=PageLangs.Get("UcFlowMetro_Send", "送件")%>');
                if (i > 0 && $($trHistory[i - 1]).find('td.ActionCell').hasClass('reject') === false) {
                    $actionCell.html('<%=PageLangs.Get("EForm_Action_AGREE", "同意")%>');
                }
            }

            //代理資訊調整
            if (user.indexOf('Owner') >= 0) {
                var target = user.substring(user.indexOf('(') + 1, user.indexOf(')'));
                var newTarget = target.replace(target.split(':')[0], '<%=PageLangs.Get("EForm_FlowMetro_Substitute", "代理")%>');
                user = user.replace(target, newTarget);
                $signCell.html(user);
                user = user.replace('<span class="Owner">', '').replace('</span>', '');
            }
        }

        if ($trHistory.length > 0 && $($trHistory[$trHistory.length - 1]).hasClass('TaskState_Approved')) {
            $($trHistory[$trHistory.length - 2]).find('.ActionCell').html('<%=PageLangs.Get("Archive", "歸檔")%>');
            $($trHistory[$trHistory.length - 1]).remove();
        }

        var checkInfo = hisInfo.filter(function (h) { return h["sign"].indexOf('(') >= 0 });
        for (var i = 0; i < checkInfo.length; i++) {
            var h = checkInfo[i];
            var reptCount = hisInfo.filter(function (x) { return h['sign'].indexOf(x['sign']) === 0 && h['stepName'] == x['stepName'] && h['signDate'] == x['signDate'] && h['index'] != x['index'] }).length;
            if (reptCount == 0) continue;

            $($trHistory[h.index]).hide();
        }
    });
</script>
