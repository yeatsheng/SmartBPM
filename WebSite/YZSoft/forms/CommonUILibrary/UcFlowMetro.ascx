<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcFlowMetro.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcFlowMetro" %>

<div class="dottedline"></div>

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
            var $stepNameCell = $($trHistory[i]).find('td.StepNameCell');
            var $dateCell = $($trHistory[i]).find('td.DateCell');

            var user = $signCell.html();
            var action = $actionCell.html();
            var stepName = $stepNameCell.html();
            var signDate = $dateCell.html();

            hisInfo.push({
                index: i,
                sign: user,
                action: action,
                stepName: stepName,
                signDate: signDate
            });

            if (action === '送件(自動)' || action === '送件(Auto)') $actionCell.html('<%=PageLangs.Get("EForm_Action_BYPASS", "跳關")%>');
            if (action === '瞭解') $actionCell.html('<%=PageLangs.Get("UcFlowMetro_Understand", "瞭解")%>');
            if (action === '上呈') $actionCell.html('<%=PageLangs.Get("UcFlowMetro_ReportTo", "上呈")%>');
            if (action.indexOf('退回') >= 0 || action.indexOf('Return') >= 0 || action.indexOf('撤回') >= 0) {
                $actionCell.html('<%=PageLangs.Get("EForm_Action_REJECT", "退件")%>');
                $actionCell.addClass('reject');
            }

            if (action === '送件') {
                $actionCell.html('<%=PageLangs.Get("UcFlowMetro_Send", "送件")%>');
                if (i > 0 && hisInfo[i].stepName.indexOf('開始') < 0) {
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

            if ($actionCell.hasClass('reject')
                && action == $($trHistory[i + 1]).find('td.ActionCell').html()
                && stepName == $($trHistory[i + 1]).find('td.StepNameCell').html()
                && signDate == $($trHistory[i + 1]).find('td.DateCell').html()) {

                var $hideTR = $($trHistory[i + 1]);
                if (user != $($trHistory[i + 1]).find('td.SignCell').html() && $signCell.find('span.Owner').length > 0) $hideTR = $($trHistory[i]);

                $hideTR.hide();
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
            if (reptCount <= 1) continue;

            $($trHistory[h.index]).hide();
        }

        if ($trHistory.length === 0) return;

        var tid = TOPCO.getUrlParams().tid;

        if (tid === undefined) return;

        var postData = { taskid: tid };
        $.ajax({
            type: 'Post',
            url: '../../Handlers/Shared.ashx?method=SignHistory',
            async: true,
            data: JSON.stringify(postData),
            success: function (result) {
                try {
                    var data = TOPCO.jsonStringToObj(result);
                    if (data.success !== undefined && !data.success) {
                        alert(data.errorMessage);
                        return;
                    }
                    var $runnginTRs = $('table.SignTraceDefault tr.DataRow');
                    var extraDesc = $runnginTRs.find("td.StepNameCell:contains('(')").html();
                    extraDesc = extraDesc.substring(extraDesc.indexOf('(') + 1).replace(')', '');

                    if (extraDesc === undefined || extraDesc === '') return;

                    for (var i = 0; i < $runnginTRs.length; i++) {
                        var $runnginTR = $($runnginTRs[i]);
                        var stepName = $runnginTR.find('td.StepNameCell').html();
                        var signDate = $runnginTR.find('td.DateCell').html();
                        var sign = $runnginTR.find('td.SignCell').html();
                        var isConsignStep = stepName.indexOf('(') >= 0;

                        if (isConsignStep === true) {
                            stepName.substr(stepName.indexOf('(') + 1).replace(')', '');
                            stepName = stepName.substr(0, stepName.indexOf('('));
                        }

                        if (signDate == '&nbsp;') signDate = null;

                        var matchData = data.filter(function (d) { return d.NodeName == stepName && d.DisplayName == sign && d.FinishAt === signDate });

                        if (matchData.length === 0) continue;

                        matchData = matchData[0];

                        if (isConsignStep === true) {
                            $runnginTR.find('td.SignCell').append('<div>' + extraDesc + ' by ' + matchData.ConSignBy + '</div>');
                        }

                        if (matchData.IsRisedConsign === true && matchData.FinishAt !== null) {
                            var $actionCell = $runnginTR.find('td.ActionCell');
                            $actionCell.append('<div>(' + extraDesc + ')</div>');
                        }

                    }

                } catch (e) {
                    console.log(e);
                    return;
                }
            },
            error: function (jqXHR, textStatus, errorThrown) {
                returnData = null;
                return;
            }
        });
    });
</script>
