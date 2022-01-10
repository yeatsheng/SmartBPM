<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormHandler.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_eform141_UceFormHandler" %>
<%@ Register Assembly="XFormDesigner.Framework" Namespace="XFormDesigner.Framework.Web.UI" TagPrefix="aspxform" %>
<%@ Register Src="UcDynamicControls.ascx" TagName="ucDynamicControls" TagPrefix="uc3" %>

<table border="0" cellspacing="1" cellpadding="2" width="95%" class="s9lh14ls1" bgcolor="#CCCCCC" id="tbDynamic">
    <tbody>
        <asp:Repeater ID="rp" runat="server" OnItemDataBound="rp_ItemDataBound">
            <ItemTemplate>
                <tr>
                    <td bgcolor="#f1f1f1" align="center" style="height: 24px; width: 9%;">
                        <span style="color: Blue;">
                            <aspxform:XCheckBox runat="server" ID="chkIsPassedTo" Text="<%# ((UceFormHandlerModel)Container.DataItem).Text %>" XDataBind="<%# ((UceFormHandlerModel)Container.DataItem).XDataBind %>" Visible="<%# !((UceFormHandlerModel)Container.DataItem).NoCheckBox %>" Enabled="false" />
                            <asp:Label runat="server" ID="lblIsPassedTo" Visible="<%# ((UceFormHandlerModel)Container.DataItem).NoCheckBox %>"><%# ((UceFormHandlerModel)Container.DataItem).Text %></asp:Label>
                        </span>
                    </td>
                    <td colspan="3" bgcolor="#FFFFFF" align="left" valign="middle" style="height: 24px">
                        <%= PageLangs.Get("QuitHandler","簽核人員") %>
                        <button type="button" data-target="<%# ((UceFormHandlerModel)Container.DataItem).TrId %>" style="height: 25px"><%= PageLangs.Get("ShowAndHide","展開/收合") %></button>
                    </td>
                </tr>
                <tr id="<%# ((UceFormHandlerModel)Container.DataItem).TrId %>">
                    <td bgcolor="#FFFFFF"></td>
                    <td colspan="3" bgcolor="#FFFFFF" style="text-align: left;">
                        <table cellspacing="0" cellpadding="0" dynamicarea="0,1" class="s9lh14ls1" style="width: 100%;" disabledfunction="Insertup;Insertdown;Newrowcopy;copy;Paste;delete;">
                            <tr style="display: none;">
                                <td></td>
                            </tr>
                            <asp:Repeater ID="rpChild" runat="server" OnItemDataBound="rpChild_ItemDataBound">
                                <ItemTemplate>
                                    <tr>
                                        <td>
                                            <uc3:ucDynamicControls ID="dyCtl" runat="server" ChkAccess="<%# ChkAccess %>" VisibleType="<%# VisibleType %>" />
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </table>
                    </td>
                </tr>
            </ItemTemplate>
        </asp:Repeater>
    </tbody>
</table>
<script type="text/javascript">
    $(document).ready(function (e) {
        $('button[data-target]').click(function () {
            $target = $('#' + $(this).data('target'));
            $target.toggle(300);
        });
    });
</script>
