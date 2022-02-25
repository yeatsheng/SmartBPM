<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UceFormApply.ascx.cs" Inherits="YZSoft_forms_CommonUILibrary_UceFormApply" ClientIDMode="Static" %>
<%@ Register TagPrefix="aspxform" Namespace="XFormDesigner.Framework.Web.UI" Assembly="XFormDesigner.Framework" %>
<table border="0" cellpadding="5" cellspacing="0" class="s9lh14ls1" style="width: 100%;">
    <tr>
        <td style="height: 10px; text-align: center;" colspan="3">
            <asp:CheckBox ID="chkReminds" runat="server" AutoPostBack="false" CssClass="s9lh14ls1"
                Visible="false" Text="表單歸檔後，請通知我。" />
        </td>
    </tr>
    <tr>
        <td align="center">
            <asp:ImageButton ID="Custom_Approve_XButton" runat="server" ImageUrl="../images/eform/form_icon_send.gif" OnClientClick="return Approve(this,true);" CssClass="hidden" />
            <div>
                <aspxform:XDropDownList ID="Custom_PostButtonList_XDropDownList" runat="server" CssClass="hidden"></aspxform:XDropDownList>
            </div>
        </td>
        <td align="center">
            <asp:ImageButton ID="Custom_Understand_XButton" runat="server" ImageUrl="../images/eform/form_icon_agree3.gif" OnClientClick="return Approve(this);" CssClass="hidden" />
        </td>
        <td align="center">
            <asp:ImageButton ID="Custom_ReportTo_XButton" runat="server" ImageUrl="../images/eform/form_icon_mboupto.gif"  OnClientClick="return Approve(this);" CssClass="hidden" />
        </td>
        <td align="center">
            <asp:ImageButton ID="Custom_RecedeBack_XButton" runat="server" ImageUrl="../images/eform/form_icon_reject.gif" OnClientClick="return RecedeBack(this);" CssClass="hidden" />
        </td>
        <td align="center">
            <asp:ImageButton ID="Custom_PostSaveDraft_XButton" runat="server" ImageUrl="../images/eform/form_icon_temp.gif" OnClientClick="return PostSaveDraft(this);" CssClass="hidden" />
        </td>
        <td align="center">
            <asp:ImageButton ID="ibtnBack" runat="server" ImageUrl="../images/eform/form_icon_back.gif" OnClientClick="gotoInBox();" />
        </td>
    </tr>
</table>
<script>
    agent.on({
        ready: function () {
            YZSoft.TOPCO.PREFIX = "uceFormApply";
        },
        afterSaveDraft: function (params, success, fail) {
            //開遮罩
            gotoInBox();
        }
    });

    PostSaveDraft = function (btn_ele) {

        if (!YZSoft.TOPCO.Custom_initComplete) return;

        var btn = YZSoft.TOPCO.getPostSaveDraftButton();
        if (btn) {
            btn.click();
        }

        return false;
    }

    RecedeBack = function (btn_ele) {

        if (!window.frameElement.containerPanel.ownerCt.ownerCt.menuRecedeBack.disabled) {
            YZSoft.TOPCO.Custom_RecedeBack_Function(this);
            return false;
        }

        YZSoft.TOPCO.Custom_RecedeRestart_Function(this);
        return false;
    }

    Approve = function (btn_ele, ext) {

        if (!YZSoft.TOPCO.Custom_initComplete) return false;

        var postBtnIndex = btn_ele.alt;
        if (postBtnIndex == '') {
            if (ext === true) postBtnIndex = agent.tryGetChechedEle(YZSoft.TOPCO.Custom_PostButtonList_XDropDownList).getValue();
            else return false;
        }

        if (postBtnIndex == 'DirectSend') {
            window.frameElement.containerPanel.ownerCt.ownerCt.btnDirectSend.click();
            return false;
        }

        window.frameElement.containerPanel.ownerCt.ownerCt.optButtons[postBtnIndex].click();
        return false;
    }
</script>
