<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormApply.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormApply" %>
<table border="0" cellpadding="5" cellspacing="0" class="s9lh14ls1" style="width: 100%;">
    <tr>
        <td style="height: 10px; text-align: center;" colspan="3">
            <asp:CheckBox ID="chkReminds" runat="server" AutoPostBack="false" CssClass="s9lh14ls1"
                Visible="false" Text="表單歸檔後，請通知我。" />
        </td>
    </tr>
    <tr>
        <td align="center">
            <asp:ImageButton ID="ibtnSend" runat="server" ImageUrl="../images/eform/form_icon_send.gif" CssClass="hidden" />
        </td>
        <td align="center">
            <asp:ImageButton ID="ibtnUnderstand" runat="server" ImageUrl="../images/eform/form_icon_agree3.gif" CssClass="hidden" />
        </td>
        <td align="center">
            <asp:ImageButton ID="ibtnReportTo" runat="server" ImageUrl="../images/eform/form_icon_mboupto.gif" CssClass="hidden" />
        </td>
        <td align="center">
            <asp:ImageButton ID="ibtnReject" runat="server" ImageUrl="../images/eform/form_icon_reject.gif" CssClass="hidden" />
        </td>
        <td align="center">
            <asp:ImageButton ID="ibtnSaveAsTemp" runat="server" ImageUrl="../images/eform/form_icon_temp.gif" CssClass="hidden" />
        </td>
        <td align="center">
            <asp:ImageButton ID="ibtnBack" runat="server" ImageUrl="../images/eform/form_icon_back.gif" OnClientClick="gotoInBox();" />
        </td>
    </tr>
</table>
<script>
    $(document).ready(function (e) {
        agent.on({
            ready: function () {
                var $ibtnSend = $('#<%= ibtnSend.ClientID %>');
                var $ibtnUnderstand = $('#<%= ibtnUnderstand.ClientID %>');
                var $ibtnReportTo = $('#<%= ibtnReportTo.ClientID %>');
                var $ibtnReject = $('#<%= ibtnReject.ClientID %>');
                var $ibtnSaveAsTemp = $('#<%= ibtnSaveAsTemp.ClientID %>');
                var items = GetOwnerCtItems();
                var index = 0;
                items.forEach(function (x) {
                    switch (x.text) {
                        case "送件":
                        case "歸檔":
                            $ibtnSend.show();
                            $ibtnSend.attr('onclick', 'return triggerClick(' + index + ')');
                            break;
                        case "存為草稿":
                        case "更新草稿":
                            $ibtnSaveAsTemp.show();
                            $ibtnSaveAsTemp.attr('onclick', 'return triggerClick(' + index + ')');
                            break;
                        case "瞭解":
                            $ibtnUnderstand.show();
                            $ibtnUnderstand.attr('onclick', 'return triggerClick(' + index + ')');
                            break;
                        case "上呈":
                            $ibtnReportTo.show();
                            $ibtnReportTo.attr('onclick', 'return triggerClick(' + index + ')');
                            break;
                        case "退回申請人":
                            $ibtnReject.show();
                            $ibtnReject.attr('onclick', 'return triggerClick(' + index + ')');
                            break;
                    }
                    index++;
                });
            }
        });
    });
</script>
