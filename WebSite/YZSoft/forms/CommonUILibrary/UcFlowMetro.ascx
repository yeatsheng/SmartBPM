<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UcFlowMetro.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UcFlowMetro" %>
<table width="100%" border="0" cellspacing="0" cellpadding="1" align="center">
    <tbody>
        <tr>
            <td align="center" height="3" class="s9lh14ls1" width="100%">
                <img src="../images/eForm/form_icon_bluedot_left.gif" align="absmiddle" height="7" width="92">
                <font color="#CC0000" id="lblStats" runat="server">目前狀態</font>
                <img src="../images/eForm/form_icon_bluedot_right.gif" align="absmiddle" height="7" width="92">
                <div id="divFlow" runat="server" style="display: none;">
                    <img src="../images/eForm/nodepic3_3.gif" align="absbottom" id="imgFlow" runat="server">
                </div>
            </td>
        </tr>
        <tr>
            <td align="center" height="3" class="s9lh14ls1" width="100%" id="tdUsers" runat="server"></td>
        </tr>
    </tbody>
</table>

<script>
    $(document).ready(function (e) {
        agent.on({
            ready: function () {
                var $trHistory = $('table.SignHistoryDefault tr');
                var isStart = true;
                var isFinish = false;
                var userName = YZSoft.LoginUser.DisplayName;
                var $lblStats = $('#<%= lblStats.ClientID %>');
                var $divFlow = $('#<%= divFlow.ClientID %>');
                var $imgFlow = $('#<%= imgFlow.ClientID %>');
                var $tdUsers = $('#<%= tdUsers.ClientID %>');
                if (isStart) $lblStats.html($lblStats.html() + ": 發起");

                if ($trHistory.lenth > 0) {
                    var length = $trHistory.length;
                    var preWord = '  ＞';
                    var appendUsers = '';
                    for (var i = 0; i < length; i++) {
                        if (i != 0) appendUsers += preWord;
                        appendUsers += $($trHistory[i]).find('td.Col2').html();
                    }

                    if (isFinish === false) {
                        appendUsers += preWord + userName;
                        length++;
                    }

                    $imgFlow.attr('src', '../images/eForm/nodepic' + length + '_' + length + '.gif');
                    $tdUsers.html(appendUsers);

                    $divFlow.show();
                    $imgFlow.show();
                    $tdUsers.show();
                }
            }
        });
    });
</script>
